From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tabby-terminal: init at 1.0.233
Date: Tue, 15 Jul 2025 05:22:35 +0000
Message-ID: <425256.rc2206417633@nixpkgs.nixlore.dev>
In-Reply-To: <425256.patch.484b389f31c4@nixpkgs.nixlore.dev>
References: <425256@nixpkgs.nixlore.dev> <425256.patch.484b389f31c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425256#discussion_r2206417633
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -17,10 +17,13 @@
> 
>  - [gtklock](https://github.com/jovanlanik/gtklock), a GTK-based lockscreen for Wayland. Available as [programs.gtklock](#opt-programs.gtklock.enable).
> +
>  - [Chrysalis](https://github.com/keyboardio/Chrysalis), a graphical configurator for Kaleidoscope-powered keyboards. Available as [programs.chrysalis](#opt-programs.chrysalis.enable).
> 
>  - [Pi-hole](https://pi-hole.net/), a DNS sinkhole for advertisements based on Dnsmasq. Available as [services.pihole-ftl](#opt-services.pihole-ftl.enable), and [services.pihole-web](#opt-services.pihole-web.enable) for the web GUI and API.
> 
> +- [Tabby](https://tabby.sh), a terminal for a more modern age.

NixOS release notes are only for NixOS modules and other NixOS-specific thangs (kernel, systemd, etc). `pkgs` aren't limited to NixOS and generally don't get mentioned in release notes at all
