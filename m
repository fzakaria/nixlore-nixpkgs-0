From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biome: added schema to build-result
Date: Sat, 14 Feb 2026 04:44:53 +0000
Message-ID: <476453.rc2806988791@nixpkgs.nixlore.dev>
In-Reply-To: <476453.rc2806417169@nixpkgs.nixlore.dev>
References: <476453@nixpkgs.nixlore.dev> <476453.rc2806417169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476453#discussion_r2806988791
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/biome/package.nix b/pkgs/by-name/bi/biome/package.nix
> @@ -51,6 +51,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      INSTA_UPDATE = "no";
>    };
>  
> +  postInstall = ''
> +    # Installs biome schema aside with the package
> +    install -D packages/@biomejs/biome/configuration_schema.json $out/share/schema.json

I will accept this, however please read the guidance on nitpicking in prs here: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#a-reviewer-requested-a-bunch-of-insubstantial-changes, I got in trouble for this for not knowing, so I am advising you for next time, to be following this.
