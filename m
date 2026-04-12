From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/environment.pointerCursor: init module
Date: Sun, 12 Apr 2026 21:50:40 +0000
Message-ID: <496672.rc3070222179@nixpkgs.nixlore.dev>
In-Reply-To: <496672.patch.33f293be3a29@nixpkgs.nixlore.dev>
References: <496672@nixpkgs.nixlore.dev> <496672.patch.33f293be3a29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496672#discussion_r3070222179
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-cursor.nix b/nixos/modules/config/system-cursor.nix
> @@ -0,0 +1,150 @@
> [...]
> +      cursor configurations.
> +
> +      To apply the configurations, the relevant subsytems must also be
> +      configured. For example, [](#opt-services.displayManager.gdm.enable) needs
> +      to be set in order for [](#opt-environment.pointerCursor.gdm.enable) to
> +      apply GDM cursor configuration'';
> +
> +    package = mkOption {

Please use mkPackageOption.
