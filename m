From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gelly: init at 0.11.0
Date: Tue, 16 Dec 2025 22:43:15 +0000
Message-ID: <471471.rc2624992383@nixpkgs.nixlore.dev>
In-Reply-To: <471471.patch.c451947458f7@nixpkgs.nixlore.dev>
References: <471471@nixpkgs.nixlore.dev> <471471.patch.c451947458f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471471#discussion_r2624992383
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gelly/package.nix b/pkgs/by-name/ge/gelly/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    hash = "sha256-fZrSfxbWkHX5yUwC4NkDmXcNDTvsdwceEBkmUmxWcoQ=";
> +  };
> +
> +  cargoHash = "sha256-vnFbRvq+EPIcJ4w+QKpkXrl5BLr/KbELbmpRGQwcaUE=";
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    glib # for `glib-compile-resources` and `glib-compile-schemas`

```suggestion
    glib # for `glib-compile-schemas` and `glib-compile-resources` (upstream build.rs)
```
