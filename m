From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove aidalgol
Date: Sat, 04 Oct 2025 01:02:41 +0000
Message-ID: <448386.rc2403634192@nixpkgs.nixlore.dev>
In-Reply-To: <448386.patch.54716a246350@nixpkgs.nixlore.dev>
References: <448386@nixpkgs.nixlore.dev> <448386.patch.54716a246350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448386#discussion_r2403634192
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/peroxide.nix b/nixos/tests/peroxide.nix
> @@ -1,7 +1,7 @@
>  { pkgs, lib, ... }:
>  {
>    name = "peroxide";
> -  meta.maintainers = with lib.maintainers; [ aidalgol ];
> +  meta.maintainers = with lib.maintainers; [ aanderse ];

@aanderse this ok by you?
