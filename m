From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bookup: init at 1.1.5
Date: Sat, 22 Nov 2025 11:35:21 +0000
Message-ID: <463964.rc2553082128@nixpkgs.nixlore.dev>
In-Reply-To: <463964.patch.3191bbd0efca@nixpkgs.nixlore.dev>
References: <463964@nixpkgs.nixlore.dev> <463964.patch.3191bbd0efca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463964#discussion_r2553082128
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bookup/package.nix b/pkgs/by-name/bo/bookup/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  libadwaita,
> +  gtksourceview5,
> +  webkitgtk_6_0,
> +  discount,
> +  sqlite,
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation （finalAttrs: {
```
