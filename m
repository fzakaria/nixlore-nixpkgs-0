From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-plots: init at 0.8.5
Date: Mon, 30 Mar 2026 22:07:11 +0000
Message-ID: <504949.rc3012432374@nixpkgs.nixlore.dev>
In-Reply-To: <504949.patch.7d512ae03956@nixpkgs.nixlore.dev>
References: <504949@nixpkgs.nixlore.dev> <504949.patch.7d512ae03956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504949#discussion_r3012432374
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-plots/package.nix b/pkgs/by-name/gn/gnome-plots/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  gobject-introspection,
> +  gtk3,
> +  libadwaita,
> +  libGL,
> +  freetype,
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {

```suggestion
python3.pkgs.buildPythonApplication (finalAttrs: {
```
