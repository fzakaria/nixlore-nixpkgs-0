From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Wed, 29 Jul 2026 07:35:48 +0000
Message-ID: <524127.rc3671996110@nixpkgs.nixlore.dev>
In-Reply-To: <524127.patch.b9a84647c1e9@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.patch.b9a84647c1e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3671996110
X-GitHub-Login: h7x4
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

```suggestion
              example = [ "BrotherHL_Workroom" "EpsonColor_Basement" ];
```
