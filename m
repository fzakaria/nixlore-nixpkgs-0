From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard-go: 0.0.20230223 -> 0.0.20250522 and refactorings
Date: Tue, 16 Sep 2025 18:50:17 +0000
Message-ID: <440959.rc2353364741@nixpkgs.nixlore.dev>
In-Reply-To: <440959.rc2347470788@nixpkgs.nixlore.dev>
References: <440959@nixpkgs.nixlore.dev> <440959.rc2347470788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440959#discussion_r2353364741
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wireguard-go/package.nix b/pkgs/by-name/wi/wireguard-go/package.nix
> @@ -54,11 +50,6 @@ buildGoModule (
>        mv $out/bin/wireguard $out/bin/wireguard-go
>      '';
>  
> -    passthru.tests.version = testers.testVersion {

Oh, okay, so I'll leave that in.
