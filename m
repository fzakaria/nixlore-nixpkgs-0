From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {d2, tala}: init and add support for tala layout engine
Date: Wed, 17 Jun 2026 15:15:51 +0000
Message-ID: <532664.rc3429303219@nixpkgs.nixlore.dev>
In-Reply-To: <532664.patch.166bbc8407de@nixpkgs.nixlore.dev>
References: <532664@nixpkgs.nixlore.dev> <532664.patch.166bbc8407de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532664#discussion_r3429303219
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tala/package.nix b/pkgs/by-name/ta/tala/package.nix
> @@ -0,0 +1,71 @@
> +{
> +  lib,
> +  stdenv,

```suggestion
  stdenvNoCC,
```
