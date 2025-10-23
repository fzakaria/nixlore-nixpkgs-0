From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal-phosh: init at 0.0.4
Date: Thu, 23 Oct 2025 12:12:14 +0000
Message-ID: <437978.rc2454916797@nixpkgs.nixlore.dev>
In-Reply-To: <437978.patch.5473ce166824@nixpkgs.nixlore.dev>
References: <437978@nixpkgs.nixlore.dev> <437978.patch.5473ce166824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437978#discussion_r2454916797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-phosh/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-phosh/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  ];
> +
> +  passthru = {
> +    updateScript = lib.updateScript { };
> +  };
> +
> +  meta = with lib; {
> +    description = "A backend implementation for xdg-desktop-portal that is using GTK/GNOME/Phosh to provide interfaces that aren't provided by the GTK portal";

```suggestion
    description = "Backend implementation for xdg-desktop-portal that is using GTK/GNOME/Phosh to provide interfaces that aren't provided by the GTK portal";
```
