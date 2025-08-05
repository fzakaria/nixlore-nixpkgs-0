From: "ProxyVT" <ProxyVT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfce.xfce4-alsa-plugin: init at 0.4.0
Date: Tue, 05 Aug 2025 10:37:39 +0000
Message-ID: <430904.rc2253939225@nixpkgs.nixlore.dev>
In-Reply-To: <430904.rc2251532900@nixpkgs.nixlore.dev>
References: <430904@nixpkgs.nixlore.dev> <430904.rc2251532900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430904#discussion_r2253939225
X-GitHub-Login: ProxyVT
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

I left only `alsa-lib` and `xfce4-panel` because without it, alsa-plugin can't be built.

[alsa-lib.log](https://github.com/user-attachments/files/21596990/alsa-lib.log)
[xfce4-panel.log](https://github.com/user-attachments/files/21597071/xfce4-panel.log)
