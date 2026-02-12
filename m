From: "kkanden" <kkanden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/uwsm: Could not find entry
Date: Thu, 12 Feb 2026 11:45:38 +0000
Message-ID: <485123.c3890452967@nixpkgs.nixlore.dev>
In-Reply-To: <485123@nixpkgs.nixlore.dev>
References: <485123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485123#issuecomment-3890452967
X-GitHub-Login: kkanden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regarding the original issue, adding `"${pkgs.hyprland}/share"` to `environment.sessionVariables.XDG_DATA_DIRS` fixed the issue for me. would it be appropriate to add this to the `withUWSM` part of the hyprland module?
