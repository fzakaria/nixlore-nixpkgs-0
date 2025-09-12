From: "scottstephens" <scottstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/tpm2, tpm2-tss, tpm2-pytss: improve usability of TPM2 FAPI
Date: Fri, 12 Sep 2025 01:40:01 +0000
Message-ID: <440251.rc2342733573@nixpkgs.nixlore.dev>
In-Reply-To: <440251.rc2342454351@nixpkgs.nixlore.dev>
References: <440251@nixpkgs.nixlore.dev> <440251.rc2342454351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440251#discussion_r2342733573
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -128,6 +153,97 @@ in
> [...]
> +      };
> +
> +      imaLogFile = lib.mkOption {
> +        description = ''
> +          The binary IMA measurements (Integrity Measurement Architecture).
> +        '';
> +        type = lib.types.str;
> +        default = "/sys/kernel/security/ima/binary_runtime_measurements";

I think you just need to have a TPM installed and have TPM support in the kernel you're running.
