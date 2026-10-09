From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Fri, 09 Oct 2026 04:56:51 +0000
Message-ID: <543078.rc4226747280@nixpkgs.nixlore.dev>
In-Reply-To: <543078.rc4009924223@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.rc4009924223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4226747280
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/driver-configuration.nix b/nixos/lib/testing/driver-configuration.nix
> @@ -59,6 +89,16 @@ in
>                type = types.listOf displayTarget;
>                default = [ ];
>              };
> +            display_exporters = lib.mkOption {

The latest version dropped the whole abstraction model and implements a single server/client pair. We will expand the code to model alternatives across needed axis as needed.
