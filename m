From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard-go: 0.0.20230223 -> 0.0.20250522 and refactorings
Date: Sun, 14 Sep 2025 18:02:30 +0000
Message-ID: <440959.rc2347470788@nixpkgs.nixlore.dev>
In-Reply-To: <440959.patch.e5af3da4df7b@nixpkgs.nixlore.dev>
References: <440959@nixpkgs.nixlore.dev> <440959.patch.e5af3da4df7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440959#discussion_r2347470788
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wireguard-go/package.nix b/pkgs/by-name/wi/wireguard-go/package.nix
> @@ -54,11 +50,6 @@ buildGoModule (
>        mv $out/bin/wireguard $out/bin/wireguard-go
>      '';
>  
> -    passthru.tests.version = testers.testVersion {

Why? It’s useful to determine whether the binary actually runs.
