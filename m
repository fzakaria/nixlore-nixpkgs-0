From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] defaultbrowser: unstable-2020-07-23 -> 1.1-unstable-2024-09-04
Date: Thu, 06 Nov 2025 20:08:20 +0000
Message-ID: <459051.rc2500658664@nixpkgs.nixlore.dev>
In-Reply-To: <459051.patch.15fdd147c640@nixpkgs.nixlore.dev>
References: <459051@nixpkgs.nixlore.dev> <459051.patch.15fdd147c640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459051#discussion_r2500658664
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/defaultbrowser/package.nix b/pkgs/by-name/de/defaultbrowser/package.nix
> @@ -3,16 +3,15 @@
>    stdenv,
>    fetchFromGitHub,
>  }:
> -
>  stdenv.mkDerivation {
>    pname = "defaultbrowser";
> -  version = "unstable-2020-07-23";
> +  version = "unstable-2024-09-04";

while you're changing this anyway, let's make it fit the [current conventions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning)
```suggestion
  version = "1.1-unstable-2024-09-04";
```
`1.1` is based on the [latest tag](https://github.com/kerma/defaultbrowser/releases/tag/1.1)
