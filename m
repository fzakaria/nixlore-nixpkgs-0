From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pi-coding-agent: 1.6.1 -> 1.7.0
Date: Mon, 30 Nov 2026 07:32:32 +0000
Message-ID: <594294.rc4736117158@nixpkgs.nixlore.dev>
In-Reply-To: <594294.patch.85a4b3ac4ed5@nixpkgs.nixlore.dev>
References: <594294@nixpkgs.nixlore.dev> <594294.patch.85a4b3ac4ed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594294#discussion_r4736117158
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix
> @@ -102,8 +102,7 @@ buildNpmPackage (finalAttrs: {
>          fd
>        ]
>      } \
> -      --set-default PI_SKIP_VERSION_CHECK 1 \
> -      --set-default PI_TELEMETRY 0

Seems that upstream has removed this flag.
