From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services/service: add flags, flagFormat
Date: Fri, 26 Jun 2026 15:05:23 +0000
Message-ID: <509595.rc3482258599@nixpkgs.nixlore.dev>
In-Reply-To: <509595.rc3107653661@nixpkgs.nixlore.dev>
References: <509595@nixpkgs.nixlore.dev> <509595.rc3107653661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509595#discussion_r3482258599
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snid/service.nix b/pkgs/by-name/sn/snid/service.nix
> @@ -141,22 +139,24 @@ in
> [...]
> -      c
> -    ]) cfg.backendCidrs
> -    ++ optional (cfg.defaultHostname != null) "-default-hostname=${cfg.defaultHostname}"
> -    ++ optional (cfg.nat46Prefix != null) "-nat46-prefix=${cfg.nat46Prefix}"
> -    ++ optional (cfg.backendPort != null) "-backend-port=${toString cfg.backendPort}"
> -    ++ optional (cfg.unixDirectory != null) "-unix-directory=${cfg.unixDirectory}"
> -    ++ optional cfg.proxyProto "-proxy-proto";
> +    ];

I'm fine with the inclusion
