From: "i-love-lean" <i-love-lean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lean4: 4.30.0 -> 4.33.0
Date: Sat, 15 Aug 2026 05:17:39 +0000
Message-ID: <545312.rc3788588549@nixpkgs.nixlore.dev>
In-Reply-To: <545312.patch.890d0fe013fc@nixpkgs.nixlore.dev>
References: <545312@nixpkgs.nixlore.dev> <545312.patch.890d0fe013fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545312#discussion_r3788588549
X-GitHub-Login: i-love-lean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lean-modules/lean4/default.nix b/pkgs/development/lean-modules/lean4/default.nix
> @@ -22,7 +23,7 @@
>  let
>    lean4 = stdenv.mkDerivation (finalAttrs: {
>      pname = "lean4";
> -    version = "4.30.0";
> +    version = "4.32.2";

This should be bumped to 4.33.0 as well.
