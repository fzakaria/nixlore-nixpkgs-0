From: "BenRaz123" <BenRaz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Wed, 05 Aug 2026 20:24:32 +0000
Message-ID: <524127.rc3723769388@nixpkgs.nixlore.dev>
In-Reply-To: <524127.rc3671996110@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.rc3671996110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3723769388
X-GitHub-Login: BenRaz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -53,6 +121,69 @@ in
> [...]
> +              type = nullOr str;
> +              description = "Optional human-readable location";
> +              example = "Workroom";
> +            };
> +            printers = mkOption {
> +              type = listOf str;
> +              default = [ ];
> +              example = lib.literalExpression ''[ "BrotherHL_Workroom" "EpsonColor_Basement" ]'';

Fixed.
