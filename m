From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustfinity: 0.3.0 -> 0.4.9
Date: Tue, 16 Jun 2026 21:12:15 +0000
Message-ID: <532389.rc3424065661@nixpkgs.nixlore.dev>
In-Reply-To: <532389.patch.7c90e1c283e4@nixpkgs.nixlore.dev>
References: <532389@nixpkgs.nixlore.dev> <532389.patch.7c90e1c283e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532389#discussion_r3424065661
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustfinity/package.nix b/pkgs/by-name/ru/rustfinity/package.nix
> @@ -1,39 +1,43 @@
> [...]
>    fetchCrate,
>    pkg-config,
>    openssl,
>  }:
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "rustfinity";
> -  version = "0.3.0";
> +  version = "0.4.9";

```suggestion
  version = "0.4.9";
  __structuredAttrs = true;
```
