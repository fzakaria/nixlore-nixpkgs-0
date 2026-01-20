From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stalwart-mail: rename to stalwart; nixos/stalwart-mail: move to stalwart
Date: Tue, 20 Jan 2026 04:28:49 +0000
Message-ID: <481815.rc2706713675@nixpkgs.nixlore.dev>
In-Reply-To: <481815.patch.aeb0bffd3808@nixpkgs.nixlore.dev>
References: <481815@nixpkgs.nixlore.dev> <481815.patch.aeb0bffd3808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481815#discussion_r2706713675
X-GitHub-Login: Pandapip1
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

Again, I can't think of any precedent for changing release notes of past releases. I would suggest moving these changes into a separate PR. Especially since the new option isn't ever going to be backported, meaning that these release notes would be providing _incorrect_ information to users of said release. Instead, please update the 26.05 release notes.
