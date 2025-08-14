From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reprepro: init at 5.4.7
Date: Thu, 14 Aug 2025 05:51:50 +0000
Message-ID: <433545.rc2275554677@nixpkgs.nixlore.dev>
In-Reply-To: <433545.patch.e102e8f63bc8@nixpkgs.nixlore.dev>
References: <433545@nixpkgs.nixlore.dev> <433545.patch.e102e8f63bc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433545#discussion_r2275554677
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reprepro/package.nix b/pkgs/by-name/re/reprepro/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  db,
> +  gpgme,
> +  libarchive,
> +  xz,
> +  zlib,
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
