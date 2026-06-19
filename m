From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxyauth: fix 404
Date: Fri, 19 Jun 2026 19:55:38 +0000
Message-ID: <533247.rc3444351409@nixpkgs.nixlore.dev>
In-Reply-To: <533247.patch.a59cc5aaebef@nixpkgs.nixlore.dev>
References: <533247@nixpkgs.nixlore.dev> <533247.patch.a59cc5aaebef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533247#discussion_r3444351409
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxyauth/package.nix b/pkgs/by-name/pr/proxyauth/package.nix
> @@ -31,6 +32,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      nettle
>    ];
>  
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +

This should be in a separate commit.
