From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loadwatch: 1.1-4-g868bd29 -> 1.1-unstable-2026-05-04
Date: Mon, 04 May 2026 17:23:34 +0000
Message-ID: <516512.rc3183257518@nixpkgs.nixlore.dev>
In-Reply-To: <516512.patch.c08c337fa7de@nixpkgs.nixlore.dev>
References: <516512@nixpkgs.nixlore.dev> <516512.patch.c08c337fa7de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516512#discussion_r3183257518
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/loadwatch/package.nix b/pkgs/by-name/lo/loadwatch/package.nix
> @@ -6,12 +6,12 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "loadwatch";
> -  version = "1.1-4-g868bd29";
> +  version = "1.1-5-gf79b9cf";


```suggestion
  version = "1.1-unstable-2026-05-04";
```

If we're editing the version, let's make it consistent with other unstable versions as per [`pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/79024f14f9376909ef5b0d4772a05f17a9e86f0e/pkgs/README.md#versioning) if there's no good reason not to.
