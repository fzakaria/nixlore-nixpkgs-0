From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/tpm2, tpm2-tss, tpm2-pytss: improve usability of TPM2 FAPI
Date: Thu, 11 Sep 2025 22:19:01 +0000
Message-ID: <440251.rc2342456860@nixpkgs.nixlore.dev>
In-Reply-To: <440251.patch.0509fb6f9764@nixpkgs.nixlore.dev>
References: <440251@nixpkgs.nixlore.dev> <440251.patch.0509fb6f9764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440251#discussion_r2342456860
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -128,6 +153,97 @@ in
> [...]
> +        description = ''
> +          The directory for the event log.
> +        '';
> +        type = lib.types.str;
> +        default = "/var/log/tpm2-tss/eventlog/";
> +      };
> +
> +      ekCertLess = lib.mkOption {

this name is sort of atrocious but it comes straight from FAPI
