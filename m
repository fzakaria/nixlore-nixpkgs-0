From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lzham: 1.0 -> 1.0-unstable-2023-05-14
Date: Tue, 04 Nov 2025 18:01:29 +0000
Message-ID: <455885.rc2491586803@nixpkgs.nixlore.dev>
In-Reply-To: <455885.patch.3cce15be8076@nixpkgs.nixlore.dev>
References: <455885@nixpkgs.nixlore.dev> <455885.patch.3cce15be8076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455885#discussion_r2491586803
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lz/lzham/package.nix b/pkgs/by-name/lz/lzham/package.nix
> @@ -5,22 +5,33 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "richgel999";
> -    repo = "lzham_codec";
> -    rev = "v${lib.replaceStrings [ "." ] [ "_" ] version}_release";
> -    sha256 = "14c1zvzmp1ylp4pgayfdfk1kqjb23xj4f7ll1ra7b18wjxc9ja1v";
> +    repo = "lzham_codec_devel";
> +    rev = "d09fc6676a0313c3814457fbc76351a68f653092";
> +    sha256 = "sha256-zKzz4gEB2dkIIAuDhKGWeV1hn8tCMVILsiQ/gu6aAEE=";

```suggestion
    hash = "...";
```

`hash` is preferred over ´sha256`, see https://nixos.org/manual/nixpkgs/unstable/#sec-pkgs-fetchers-fetchurl-inputs
