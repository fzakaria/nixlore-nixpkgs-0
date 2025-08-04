From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfce.xfce4-alsa-plugin: init at 0.4.0
Date: Mon, 04 Aug 2025 13:43:47 +0000
Message-ID: <430904.rc2251545423@nixpkgs.nixlore.dev>
In-Reply-To: <430904.patch.280275e010e4@nixpkgs.nixlore.dev>
References: <430904@nixpkgs.nixlore.dev> <430904.patch.280275e010e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430904#discussion_r2251545423
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-alsa-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-alsa-plugin/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    url = "https://github.com/equeim/xfce4-alsa-plugin";
> +    rev-prefix = "xfce4-alsa-plugin-";
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/equeim/xfce4-alsa-plugin";
> +    description = "Simple ALSA volume control for xfce4-panel";
> +    license = licenses.gpl3;

[licenses.gpl3Plus](https://github.com/equeim/xfce4-alsa-plugin/blob/3d8dee3a9e95c79789fc3a3b7354b84929b901ae/src/xfce4-alsa-plugin.vala#L3).
