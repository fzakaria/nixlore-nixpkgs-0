From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/tpm2, tpm2-tss, tpm2-pytss: improve usability of TPM2 FAPI
Date: Fri, 12 Sep 2025 16:58:46 +0000
Message-ID: <440251.rc2344919934@nixpkgs.nixlore.dev>
In-Reply-To: <440251.rc2342455597@nixpkgs.nixlore.dev>
References: <440251@nixpkgs.nixlore.dev> <440251.rc2342455597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440251#discussion_r2344919934
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -128,6 +153,97 @@ in
> [...]
> +      };
> +
> +      ekFingerprint = lib.mkOption {
> +        description = ''
> +          The fingerprint of the endorsement key.
> +        '';
> +        type = lib.types.nullOr lib.types.str;
> +        default = null;

I'd love to see this explanation show up in the description.
