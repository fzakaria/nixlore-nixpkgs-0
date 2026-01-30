From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tonearm: init at 1.1.0
Date: Fri, 30 Jan 2026 15:49:55 +0000
Message-ID: <482825.rc2746889445@nixpkgs.nixlore.dev>
In-Reply-To: <482825.patch.f7d667dde28a@nixpkgs.nixlore.dev>
References: <482825@nixpkgs.nixlore.dev> <482825.patch.f7d667dde28a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482825#discussion_r2746889445
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tonearm/package.nix b/pkgs/by-name/to/tonearm/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    install -Dm644 internal/icons/hicolor/128x128/apps/dev.dergs.Tonearm.png -t $out/share/icons/hicolor/128x128/apps
> +    install -Dm644 internal/icons/hicolor/symbolic/apps/dev.dergs.Tonearm-symbolic.svg -t $out/share/icons/hicolor/symbolic/apps
> +    install -Dm644 internal/settings/dev.dergs.Tonearm.gschema.xml -t $out/share/glib-2.0/schemas
> +    glib-compile-schemas $out/share/glib-2.0/schemas
> +  '';
> +
> +  meta = {
> +    description = "Tonearm is a GTK client for TIDAL written in GoLang.";

```suggestion
    description = "Tonearm is a GTK client for TIDAL written in Golang";
```
