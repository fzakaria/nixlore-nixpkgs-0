From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crow-translate: 3.1.0 -> 4.0.2
Date: Fri, 12 Sep 2025 21:59:40 +0000
Message-ID: <441512.rc2345507770@nixpkgs.nixlore.dev>
In-Reply-To: <441512.patch.c158b6865ff5@nixpkgs.nixlore.dev>
References: <441512@nixpkgs.nixlore.dev> <441512.patch.c158b6865ff5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441512#discussion_r2345507770
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crow-translate/package.nix b/pkgs/by-name/cr/crow-translate/package.nix
> @@ -5,59 +5,61 @@
> [...]
> +  onnxruntime,
> +  withPiper ? true,
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "crow-translate";
> -  version = "3.1.0";
> +  version = "v4.0.2";

I missed this earlier. The version needs to start with a digit, as per [the docs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning).

```suggestion
  version = "4.0.2";
```
