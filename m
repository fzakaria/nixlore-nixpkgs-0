From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icecream-sundae: init at v1.1.0
Date: Sun, 20 Jul 2025 15:25:25 +0000
Message-ID: <426953.rc2217861268@nixpkgs.nixlore.dev>
In-Reply-To: <426953.patch.d96642705c7e@nixpkgs.nixlore.dev>
References: <426953@nixpkgs.nixlore.dev> <426953.patch.d96642705c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426953#discussion_r2217861268
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icecream-sundae/package.nix b/pkgs/by-name/ic/icecream-sundae/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ninja,
> +  nix-update-script,
> +  pkg-config,
> +  stdenv,
> +  zstd,
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
A bit more preferable than rec. Also there's job getting done on making it propagate differently than rec
