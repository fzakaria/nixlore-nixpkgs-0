From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] mignon-icon-theme: init at 2025-09-05
Date: Fri, 12 Sep 2025 22:02:59 +0000
Message-ID: <442488.rc2345511011@nixpkgs.nixlore.dev>
In-Reply-To: <442488.patch.f3b17af3ecf9@nixpkgs.nixlore.dev>
References: <442488@nixpkgs.nixlore.dev> <442488.patch.f3b17af3ecf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442488#discussion_r2345511011
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mignon-icon-theme/package.nix b/pkgs/by-name/mi/mignon-icon-theme/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    adwaita-icon-theme
> +    kdePackages.breeze-icons
> +  ];
> +
> +  dontBuild = true;
> +  dontDropIconThemeCache = true;
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
`with` before attrsets (especially `with lib`) was abused to death in the past and is now frowned upon. before lists (like `meta.maintainers`) it's fine tho
