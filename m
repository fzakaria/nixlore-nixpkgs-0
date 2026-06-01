From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbd: 2.9.0 -> 2.10-rc1
Date: Mon, 01 Jun 2026 18:35:56 +0000
Message-ID: <520630.rc3336356707@nixpkgs.nixlore.dev>
In-Reply-To: <520630.patch.33425626161b@nixpkgs.nixlore.dev>
References: <520630@nixpkgs.nixlore.dev> <520630.patch.33425626161b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520630#discussion_r3336356707
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kb/kbd/package.nix b/pkgs/by-name/kb/kbd/package.nix
> @@ -26,14 +26,14 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "kbd" + lib.optionalString withVlock "-vlock";
> -  version = "2.9.0";
> +  version = "2.10-rc1";

```suggestion
  version = "2.10.0";
```
