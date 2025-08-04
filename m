From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfce.xfce4-alsa-plugin: init at 0.4.0
Date: Mon, 04 Aug 2025 13:38:50 +0000
Message-ID: <430904.rc2251532900@nixpkgs.nixlore.dev>
In-Reply-To: <430904.patch.280275e010e4@nixpkgs.nixlore.dev>
References: <430904@nixpkgs.nixlore.dev> <430904.patch.280275e010e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430904#discussion_r2251532900
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-alsa-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-alsa-plugin/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    xfce4-dev-tools
> +    gtk3
> +  ];
> +
> +  buildInputs = [
> +    gtk3
> +    xfce4-panel
> +    libxfce4ui

How is this used? (you probably should only keep this if the plugin uses libxfce4ui's data types directly, though I haven't found this in upstream's `meson.build`...).
