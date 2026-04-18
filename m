From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_sm64coopdx_1.3.2_=E2=86=92_1.4.1?=
Date: Sat, 18 Apr 2026 22:19:41 +0000
Message-ID: <510815.c4274670403@nixpkgs.nixlore.dev>
In-Reply-To: <510815@nixpkgs.nixlore.dev>
References: <510815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510815#issuecomment-4274670403
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### Nixpkgs version
> 
> - Unstable (26.05)

sm64coopdx is already version 1.4.1 in unstable https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/sm/sm64coopdx/package.nix#L43

https://github.com/NixOS/nixpkgs/blob/4bd9165a9165d7b5e33ae57f3eecbcb28fb231c9/pkgs/by-name/sm/sm64coopdx/package.nix#L41-L43

Just to be sure, I ran `NIXPKGS_ALLOW_UNFREE=1 nix build --impure nixpkgs/nixos-unstable-small#sm64coopdx` and then `result/bin/sm64coopdx` and the window title says `v1.4.1`. If I'm missing something please let me know.
