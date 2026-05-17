From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: remove IFD
Date: Sun, 17 May 2026 11:58:56 +0000
Message-ID: <521022.rc3254582658@nixpkgs.nixlore.dev>
In-Reply-To: <521022.rc3254562977@nixpkgs.nixlore.dev>
References: <521022@nixpkgs.nixlore.dev> <521022.rc3254562977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521022#discussion_r3254582658
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/opensnitch.nix b/nixos/modules/services/security/opensnitch.nix
> @@ -57,92 +57,18 @@ in
> [...]
> -              type = lib.types.ints.between 0 4;
> -              description = ''
> -                Default log level from 0 to 4 (debug, info, important, warning,
> -                error).
> -              '';
> -            };
> -
> -            Firewall = lib.mkOption {

thanks
