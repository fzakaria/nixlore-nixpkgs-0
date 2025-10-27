From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh: terminal output broken with ControlPersist
Date: Mon, 27 Oct 2025 18:30:36 +0000
Message-ID: <456221.c3452733065@nixpkgs.nixlore.dev>
In-Reply-To: <456221@nixpkgs.nixlore.dev>
References: <456221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456221#issuecomment-3452733065
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I merged https://github.com/NixOS/nixpkgs/pull/456258.

Once this lands in unstable, it's recommended to set `programs.ssh.package = pkgs.openssh_10_2;` until master catches up with staging.
