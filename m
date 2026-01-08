From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starship-jj: init at 0.7.0
Date: Thu, 08 Jan 2026 11:40:58 +0000
Message-ID: <466889.rc2672022266@nixpkgs.nixlore.dev>
In-Reply-To: <466889.patch.c560c39f9492@nixpkgs.nixlore.dev>
References: <466889@nixpkgs.nixlore.dev> <466889.patch.c560c39f9492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466889#discussion_r2672022266
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starship-jj/package.nix b/pkgs/by-name/st/starship-jj/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +  rustPlatform,
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "starship-jj";
> +  version = "0.7.0";
> +
> +  src = fetchCrate {
> +    inherit pname version;

```suggestion
    inherit (finalAttrs) pname version;
```
