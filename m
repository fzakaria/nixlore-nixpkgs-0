From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amethyst-mod-manager{,-unfree}: init at 2.6.1; python3Packages.libloot: init at 0.29.6
Date: Tue, 03 Nov 2026 17:41:37 +0000
Message-ID: <547296.rc4458355963@nixpkgs.nixlore.dev>
In-Reply-To: <547296.rc4454208451@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev> <547296.rc4454208451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296#discussion_r4458355963
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amethyst-mod-manager/disable-update-notifications.diff b/pkgs/by-name/am/amethyst-mod-manager/disable-update-notifications.diff
> @@ -0,0 +1,25 @@
> [...]
> + 
> + def load_update_notifications() -> bool:
> +-    """Whether to show the app-update banner on startup (default True)."""
> ++    """Whether to show the app-update banner on startup (default False)."""
> +     path = get_ui_config_path()
> +     if not path.is_file():
> +-        return True
> ++        return False

Maybe there's a way to do that, just did what I thought was easiest. For those that want to get alerted to a new update then they can re-enable it, even if it's only checking the AUR.
