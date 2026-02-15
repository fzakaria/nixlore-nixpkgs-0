From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] treewide: move env variable(s) into env for structuredAttrs (H-J)
Date: Sun, 15 Feb 2026 20:10:34 +0000
Message-ID: <490081.rc2809897743@nixpkgs.nixlore.dev>
In-Reply-To: <490081.patch.9b1e7a73be4e@nixpkgs.nixlore.dev>
References: <490081@nixpkgs.nixlore.dev> <490081.patch.9b1e7a73be4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490081#discussion_r2809897743
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tunefish/package.nix b/pkgs/by-name/tu/tunefish/package.nix
> @@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    # silences build warnings
> -  HOME = "/build";
> +  env.HOME = "/build";

Same here.
