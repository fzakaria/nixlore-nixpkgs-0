From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tt-smi: 3.0.30 -> 5.2.0
Date: Fri, 05 Jun 2026 22:07:06 +0000
Message-ID: <528593.rc3365640154@nixpkgs.nixlore.dev>
In-Reply-To: <528593.patch.77bdaafa0db6@nixpkgs.nixlore.dev>
References: <528593@nixpkgs.nixlore.dev> <528593.patch.77bdaafa0db6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528593#discussion_r3365640154
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luwen/package.nix b/pkgs/by-name/lu/luwen/package.nix
> @@ -6,25 +6,20 @@
>  }:
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "luwen";
> -  version = "0.7.14";
> +  version = "0.8.5";

```suggestion
  version = "0.8.5";
  
  __structuredAttrs = true;
```
nit
