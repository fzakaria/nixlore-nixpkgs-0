From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pop-gtk-theme: reinit at 5.5.1
Date: Wed, 30 Sep 2026 11:51:47 +0000
Message-ID: <568404.rc4144259813@nixpkgs.nixlore.dev>
In-Reply-To: <568404.patch.e7902a5e2494@nixpkgs.nixlore.dev>
References: <568404@nixpkgs.nixlore.dev> <568404.patch.e7902a5e2494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568404#discussion_r4144259813
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pop-gtk-theme/package.nix b/pkgs/by-name/po/pop-gtk-theme/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    description = "System76 Pop GTK theme";
> +    homepage = "https://github.com/pop-os/gtk-theme";
> +    license = with lib.licenses; [
> +      gpl3Only
> +      lgpl21Only
> +      cc-by-sa-40
> +    ];
> +    platforms = lib.platforms.linux;

Suggestion for follow-up

```suggestion
    platforms = lib.platforms.all;
```
