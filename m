From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stalwart-mail: rename to stalwart; nixos/stalwart-mail: move to stalwart
Date: Tue, 20 Jan 2026 20:58:13 +0000
Message-ID: <481815.rc2710048279@nixpkgs.nixlore.dev>
In-Reply-To: <481815.rc2706713675@nixpkgs.nixlore.dev>
References: <481815@nixpkgs.nixlore.dev> <481815.rc2706713675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481815#discussion_r2710048279
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -741,7 +741,7 @@ Use `services.pipewire.extraConfig` or `services.pipewire.configPackages` for Pi
>  
>  - `services.soju` now has a wrapper for the `sojuctl` command, pointed at the service config file. It also has the new option `adminSocket.enable`, which creates a unix admin socket at `/run/soju/admin`.
>  
> -- `services.stalwart-mail` uses the legacy version 0.6.X as default because newer `stalwart-mail` versions require a [manual upgrade process](https://github.com/stalwartlabs/mail-server/blob/main/UPGRADING.md). Change [`services.stalwart-mail.package`](#opt-services.stalwart-mail.package) to `pkgs.stalwart-mail` if you wish to switch to the new version.
> +- `services.stalwart` uses the legacy version 0.6.X as default because newer `stalwart` versions require a [manual upgrade process](https://github.com/stalwartlabs/stalwart/blob/main/UPGRADING.md). Change [`services.stalwart.package`](#opt-services.stalwart.package) to `pkgs.stalwart` if you wish to switch to the new version.

see: https://github.com/NixOS/nixpkgs/pull/481815#discussion_r2710024820
