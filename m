From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtree: 1.13.3 -> 1.13.5, adopt
Date: Tue, 17 Feb 2026 00:38:53 +0000
Message-ID: <490848.rc2814498902@nixpkgs.nixlore.dev>
In-Reply-To: <490848.patch.f74f7b3d3ca4@nixpkgs.nixlore.dev>
References: <490848@nixpkgs.nixlore.dev> <490848.patch.f74f7b3d3ca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490848#discussion_r2814498902
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtree/package.nix b/pkgs/by-name/gt/gtree/package.nix
> @@ -27,10 +30,11 @@ buildGoModule (finalAttrs: {
> [...]
>      "-w"
>      "-X=main.Version=${finalAttrs.version}"
> -    "-X=main.Revision=${finalAttrs.src.rev}"
> +    "-X=main.Revision=${finalAttrs.src.tag}"
>    ];
>  
>    passthru.tests = {
> +    updateScript = nix-update-script { };

this sets passthru.tests.updateScript :)
