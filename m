From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zapret2: init module
Date: Sun, 09 Aug 2026 16:52:04 +0000
Message-ID: <512297.rc3744529809@nixpkgs.nixlore.dev>
In-Reply-To: <512297.patch.6c74807efcf5@nixpkgs.nixlore.dev>
References: <512297@nixpkgs.nixlore.dev> <512297.patch.6c74807efcf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512297#discussion_r3744529809
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zapret2.nix b/nixos/modules/services/networking/zapret2.nix
> @@ -0,0 +1,560 @@
> [...]
> +        example = 400;
> +        description = ''
> +          The nfqueue queue number to use. This number must be unique between
> +          all other programs using nfqueue.
> +        '';
> +      };
> +
> +      desyncMark = lib.mkOption {

Maybe `desyncFwmark` or similar? We already use that in a few places, and so does the kernel.
