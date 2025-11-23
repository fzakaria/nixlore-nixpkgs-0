From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kreya: init at 1.18.0
Date: Sun, 23 Nov 2025 03:24:27 +0000
Message-ID: <462064.rc2553730458@nixpkgs.nixlore.dev>
In-Reply-To: <462064.patch.75830833efea@nixpkgs.nixlore.dev>
References: <462064@nixpkgs.nixlore.dev> <462064.patch.75830833efea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462064#discussion_r2553730458
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kreya/package.nix b/pkgs/by-name/kr/kreya/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  icu,
> +  gtk4,
> +  webkitgtk_6_0,
> +  openssl,
> +}:
> +
> +let
> +  libraryPath = lib.makeLibraryPath libraries;

```suggestion
```
