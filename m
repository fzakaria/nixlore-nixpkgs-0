From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnomeExtensions: update for gnome 51
Date: Sun, 25 Oct 2026 13:46:05 +0000
Message-ID: <575552.rc4371051137@nixpkgs.nixlore.dev>
In-Reply-To: <575552.patch.bae8d83a8d0f@nixpkgs.nixlore.dev>
References: <575552@nixpkgs.nixlore.dev> <575552.patch.bae8d83a8d0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575552#discussion_r4371051137
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/default.nix b/pkgs/desktops/gnome/extensions/default.nix
> @@ -101,6 +101,10 @@ rec {
>          tilingnome = throw "'gnomeExtensions.tilingnome' has been removed due to lack of upstream maintenance";
>          topicons-plus = throw "'gnomeExtensions.topicons-plus' has been removed due to lack of upstream maintenance";
>          window-corner-preview = throw "'gnomeExtensions.window-corner-preview' has been removed due to lack of upstream maintenance";
> +        lock-keys = throw "'gnomeExtensions.lock-keys' has been removed due to lack of upstream maintenance";
> +        system-monitor-3 = throw "'gnomeExtensions.system-monitor-3' has been removed due to lack of upstream maintenance";
> +        system-monitor-5 = throw "'gnomeExtensions.system-monitor-5' has been removed due to lack of upstream maintenance";
> +        tailscale-qs-2 = throw "'gnomeExtensions.tailscale-qs-2' has been removed due to lack of upstream maintenance";

Not sure if we should add these. AIUI we only added these for manually packaged extensions in the past.
