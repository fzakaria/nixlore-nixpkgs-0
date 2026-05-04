From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/coredump: migrate to RFC 42-style settings
Date: Mon, 04 May 2026 08:28:09 +0000
Message-ID: <497098.rc3180258355@nixpkgs.nixlore.dev>
In-Reply-To: <497098.patch.ab076fc22ddb@nixpkgs.nixlore.dev>
References: <497098@nixpkgs.nixlore.dev> <497098.patch.ab076fc22ddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497098#discussion_r3180258355
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/coredump.nix b/nixos/modules/system/boot/systemd/coredump.nix
> @@ -65,6 +74,8 @@ in
>                }}"
>              ];
>            };
> +
> +        "sysctl.d/50-default.conf".source = "${systemd}/example/sysctl.d/50-default.conf";

This seems like an unrelated change, right? Please remove.
