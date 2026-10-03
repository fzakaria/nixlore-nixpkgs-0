From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wusel: init of package and module
Date: Sat, 03 Oct 2026 16:50:13 +0000
Message-ID: <562467.rc4174002257@nixpkgs.nixlore.dev>
In-Reply-To: <562467.patch.e107847bfc72@nixpkgs.nixlore.dev>
References: <562467@nixpkgs.nixlore.dev> <562467.patch.e107847bfc72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562467#discussion_r4174002257
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wu/wusel/package.nix b/pkgs/by-name/wu/wusel/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +    install -Dm644 integration/icons/at.itbh.Wusel.svg \
> +      $out/share/icons/hicolor/scalable/apps/at.itbh.Wusel.svg
> +    install -Dm644 integration/icons/at.itbh.Wusel-symbolic.svg \
> +      $out/share/icons/hicolor/symbolic/apps/at.itbh.Wusel-symbolic.svg
> +
> +    # Search-provider launcher + its registration; the GNOME Shell .service
> +    # runs on demand via D-Bus activation.
> +    install -Dm644 integration/gnome-search/at.itbh.Wusel.desktop \

I think this is redundant with the `makeDesktopItem` below
