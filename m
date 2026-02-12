From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uwsm: remove dependency on services.displayManager
Date: Thu, 12 Feb 2026 15:07:03 +0000
Message-ID: <489812.c3891494162@nixpkgs.nixlore.dev>
In-Reply-To: <489812@nixpkgs.nixlore.dev>
References: <489812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489812#issuecomment-3891494162
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it maybe make more sense to just put those into `environment.systemPackages`, and then let UWSM set `environment.pathsToLink = [ "/share/wayland-sessions" ]`?
