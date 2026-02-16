From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hittekaart: init at 0.1.0
Date: Mon, 16 Feb 2026 07:08:19 +0000
Message-ID: <490336.rc2810963181@nixpkgs.nixlore.dev>
In-Reply-To: <490336.patch.59455d695acf@nixpkgs.nixlore.dev>
References: <490336@nixpkgs.nixlore.dev> <490336.patch.59455d695acf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490336#discussion_r2810963181
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hittekaart/package.nix b/pkgs/by-name/hi/hittekaart/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  buildInputs = [ sqlite ];
> +
> +  meta = {
> +    description = "Renders heatmaps by reading GPX files and generating OSM overlay tiles";
> +    homepage = "https://codeberg.org/dunj3/hittekaart";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ sikmir ];

I think this tool safely falls under geospatial/OSM category and packaging is simple. 

```suggestion
    teams = [ lib.teams.geospatial ];
```
