From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lxde: drop scope and migrate to by-name
Date: Wed, 03 Sep 2025 09:13:50 +0000
Message-ID: <438741.rc2318333155@nixpkgs.nixlore.dev>
In-Reply-To: <438741.rc2317222606@nixpkgs.nixlore.dev>
References: <438741@nixpkgs.nixlore.dev> <438741.rc2317222606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438741#discussion_r2318333155
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1471,6 +1471,25 @@ mapAliases {
>    lumail = throw "'lumail' has been removed since its upstream is unavailable"; # Added 2025-05-07
>    lv_img_conv = throw "'lv_img_conv' has been removed from nixpkgs as it is broken"; # Added 2024-06-18
>    lxd = lib.warnOnInstantiate "lxd has been renamed to lxd-lts" lxd-lts; # Added 2024-04-01
> +
> +  lxde = {
> +    gtk2-x11 = throw "'lxde.gtk2-x11' has been removed. Usse 'gtk2-x11' directly.";

Is already is in top-level :)
