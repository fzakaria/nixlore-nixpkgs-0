From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.gtkttk: init at 0.9
Date: Tue, 03 Mar 2026 13:59:45 +0000
Message-ID: <496063.rc2878433989@nixpkgs.nixlore.dev>
In-Reply-To: <496063.patch.a016be1d6e45@nixpkgs.nixlore.dev>
References: <496063@nixpkgs.nixlore.dev> <496063.patch.a016be1d6e45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496063#discussion_r2878433989
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/gt/gtkttk/package.nix b/pkgs/development/tcl-modules/by-name/gt/gtkttk/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    gdk-pixbuf-xlib
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://github.com/Geballin/gtkTtk";
> +    description = "TTK theme that give Tk applications a native GTK look and feel.";

```suggestion
    description = "TTK theme that gives Tk applications a native GTK look and feel";
```
