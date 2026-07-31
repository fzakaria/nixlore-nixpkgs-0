From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] colloid-gtk-theme: revert removal and remove GTK2
Date: Fri, 31 Jul 2026 17:01:37 +0000
Message-ID: <547790.rc3692079002@nixpkgs.nixlore.dev>
In-Reply-To: <547790.patch.725cdc8bb4a2@nixpkgs.nixlore.dev>
References: <547790@nixpkgs.nixlore.dev> <547790.patch.725cdc8bb4a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547790#discussion_r3692079002
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/colloid-gtk-theme/package.nix b/pkgs/by-name/co/colloid-gtk-theme/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    '';
> +
> +    meta = {
> +      description = "Modern and clean Gtk theme";
> +      homepage = "https://github.com/vinceliuice/Colloid-gtk-theme";
> +      license = lib.licenses.gpl3Only;
> +      platforms = lib.platforms.unix;
> +      maintainers = [ lib.maintainers.romildo lib.maintainers.chvp ];

```suggestion
      maintainers = with lib.maintainers; [
        romildo
        chvp
      ];
```

Should fix nixfmt
