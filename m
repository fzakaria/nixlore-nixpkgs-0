From: "ProxyVT" <ProxyVT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfce.xfce4-alsa-plugin: init at 0.4.0
Date: Tue, 05 Aug 2025 10:37:30 +0000
Message-ID: <430904.rc2253938891@nixpkgs.nixlore.dev>
In-Reply-To: <430904.rc2251525475@nixpkgs.nixlore.dev>
References: <430904@nixpkgs.nixlore.dev> <430904.rc2251525475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430904#discussion_r2253938891
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-alsa-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-alsa-plugin/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    meson
> +    vala
> +    pkg-config
> +    alsa-lib
> +    ninja
> +    gettext
> +    xfce4-dev-tools
> +    gtk3

I kept `ninja` and `gettext` as they are hard dependencies.

[ninja.log](https://github.com/user-attachments/files/21596246/ninja.log)
[gettext.log](https://github.com/user-attachments/files/21596934/gettext.log)
