From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfce.xfce4-alsa-plugin: init at 0.4.0
Date: Mon, 04 Aug 2025 13:33:45 +0000
Message-ID: <430904.rc2251519309@nixpkgs.nixlore.dev>
In-Reply-To: <430904.patch.280275e010e4@nixpkgs.nixlore.dev>
References: <430904@nixpkgs.nixlore.dev> <430904.patch.280275e010e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430904#discussion_r2251519309
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-alsa-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-alsa-plugin/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    hash = "sha256-95uVHDyXji8dut7qfE5V/uBBt6DPYF/YfudHe7HJcE8=";
> +  };
> +
> +  nativeBuildInputs = [
> +    meson
> +    vala
> +    pkg-config
> +    alsa-lib

Should be moved to `buildInputs` (you can check this with `strictDeps = true`).
