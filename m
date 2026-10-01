From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clash-verge-rev: 2.5.2 -> 2.5.10
Date: Thu, 01 Oct 2026 08:40:53 +0000
Message-ID: <567454.rc4153453174@nixpkgs.nixlore.dev>
In-Reply-To: <567454.rc4120349143@nixpkgs.nixlore.dev>
References: <567454@nixpkgs.nixlore.dev> <567454.rc4120349143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567454#discussion_r4153453174
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/clash-verge.nix b/nixos/modules/programs/clash-verge.nix
> @@ -83,10 +83,16 @@
>  
>        networking.firewall.checkReversePath = lib.mkIf cfg.tunMode (lib.mkDefault "loose");
>  
> -      systemd.services.clash-verge = lib.mkIf cfg.serviceMode {
> +      systemd.services.clash-verge-service = lib.mkIf cfg.serviceMode {

Sorry I confused between [`@`: instance of a service template](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html#Service%20Templates) and `.`: unit type.
