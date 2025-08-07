From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rewaita: init at 1.0.1
Date: Thu, 07 Aug 2025 03:48:48 +0000
Message-ID: <430435.rc2258901261@nixpkgs.nixlore.dev>
In-Reply-To: <430435.patch.642de91793cf@nixpkgs.nixlore.dev>
References: <430435@nixpkgs.nixlore.dev> <430435.patch.642de91793cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430435#discussion_r2258901261
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rewaita/package.nix b/pkgs/by-name/re/rewaita/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkg-config
> +    wrapGAppsHook4
> +    glib

```suggestion
  strictDeps = true;

  nativeBuildInputs = [
    meson
    ninja
    pkg-config
    wrapGAppsHook4
    glib
    gtk4
```
