From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsshd: 0.1.9 -> 0.1.11
Date: Mon, 30 Nov 2026 07:33:27 +0000
Message-ID: <594923.rc4736123907@nixpkgs.nixlore.dev>
In-Reply-To: <594923.patch.0e031df9c6ff@nixpkgs.nixlore.dev>
References: <594923@nixpkgs.nixlore.dev> <594923.patch.0e031df9c6ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594923#discussion_r4736123907
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tsshd/package.nix b/pkgs/by-name/ts/tsshd/package.nix
> @@ -2,56 +2,47 @@
>    lib,
>    buildGoModule,
>    fetchFromGitHub,
> -  stdenv,
> +  python3,

Add `fetchpatch` for the backport suggested below.
```suggestion
  fetchpatch,
  python3,
```
