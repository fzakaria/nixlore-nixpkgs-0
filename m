From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxyauth: fix 404
Date: Fri, 19 Jun 2026 19:56:15 +0000
Message-ID: <533247.rc3444353368@nixpkgs.nixlore.dev>
In-Reply-To: <533247.patch.a59cc5aaebef@nixpkgs.nixlore.dev>
References: <533247@nixpkgs.nixlore.dev> <533247.patch.a59cc5aaebef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533247#discussion_r3444353368
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxyauth/package.nix b/pkgs/by-name/pr/proxyauth/package.nix
> @@ -13,10 +13,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>  
> -  src = fetchFromGitHub {
> +  src = fetchFromForgejo {
> +    domain = "git.proxyauth.app";
>      owner = "ProxyAuth";
>      repo = "ProxyAuth";
> -    tag = finalAttrs.version;
> +    rev = "13b353e4a8b34fc1736c834cfcaa9afe06e8abf8";

```suggestion
    # <explanation-for-why-we-dont-use-a-tag>
    rev = "13b353e4a8b34fc1736c834cfcaa9afe06e8abf8";
```
Something like "No tags on GitLab". Depends on what is the reason ofc.
