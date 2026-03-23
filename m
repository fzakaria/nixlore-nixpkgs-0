From: "DeimElias" <DeimElias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbz: init at 1.2.2
Date: Mon, 23 Mar 2026 06:56:06 +0000
Message-ID: <498106.rc2973212138@nixpkgs.nixlore.dev>
In-Reply-To: <498106.patch.74247edddfff@nixpkgs.nixlore.dev>
References: <498106@nixpkgs.nixlore.dev> <498106.patch.74247edddfff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498106#discussion_r2973212138
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbz/package.nix b/pkgs/by-name/qb/qbz/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  makeWrapper,
> +  nix-update-script,
> +  nodejs,
> +  npmHooks,
> +  openssl,
> +  pkg-config,
> +  rustPlatform,
> +  webkitgtk_4_1,

```suggestion
  webkitgtk_4_1,
  wrapGAppsHook4,
  glib,
  gtk4,
```
