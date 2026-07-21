From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logrotate: Copy configFile to /etc, remove option
Date: Tue, 21 Jul 2026 19:07:33 +0000
Message-ID: <512581.rc3624986133@nixpkgs.nixlore.dev>
In-Reply-To: <512581.rc3615360584@nixpkgs.nixlore.dev>
References: <512581@nixpkgs.nixlore.dev> <512581.rc3615360584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512581#discussion_r3624986133
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -255,27 +255,6 @@ in
> [...]
> -            "/var/log/*.log" {
> -              rotate 4
> -              weekly
> -            }
> -          ''';
> -        '';
> -      };
> -

That's true, will add that.
