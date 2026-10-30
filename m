From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Fri, 30 Oct 2026 03:28:58 +0000
Message-ID: <552103.rc4420169928@nixpkgs.nixlore.dev>
In-Reply-To: <552103.rc4412963776@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.rc4412963776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4420169928
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/provision.nix b/nixos/modules/services/mail/stalwart/provision.nix
> @@ -0,0 +1,205 @@
> [...]
> +        }
> +      ];
> +
> +      systemd.services.stalwart-provision = {
> +        description = "Stalwart Configuration Provisioning";
> +        wantedBy = [ "multi-user.target" ];
> +        partOf = [ "stalwart.service" ];
> +        after = [ "stalwart.service" ];

thank you! i don't have the most experience with the details of systemd modules, so i'm glad to learn more <3
