From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bunbun: 1.5.0 -> 1.6.1
Date: Sun, 21 Jun 2026 14:36:06 +0000
Message-ID: <533737.rc3448579662@nixpkgs.nixlore.dev>
In-Reply-To: <533737.patch.0641f5a26e22@nixpkgs.nixlore.dev>
References: <533737@nixpkgs.nixlore.dev> <533737.patch.0641f5a26e22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533737#discussion_r3448579662
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bunbun/package.nix b/pkgs/by-name/bu/bunbun/package.nix
> @@ -8,16 +8,17 @@
>  
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "bunbun";
> -  version = "1.5.0";
> +  version = "1.6.1";

```suggestion
  version = "1.6.1";
  __structuredAttrs = true;
```
