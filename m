From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/tpm2, tpm2-tss, tpm2-pytss: improve usability of TPM2 FAPI
Date: Fri, 12 Sep 2025 17:14:28 +0000
Message-ID: <440251.rc2344966199@nixpkgs.nixlore.dev>
In-Reply-To: <440251.rc2342488475@nixpkgs.nixlore.dev>
References: <440251@nixpkgs.nixlore.dev> <440251.rc2342488475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440251#discussion_r2344966199
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tpm2.nix b/nixos/tests/tpm2.nix
> @@ -0,0 +1,74 @@
> [...]
> +      security.sudo.wheelNeedsPassword = false;
> +
> +      security.tpm2 = {
> +        enable = true;
> +        pkcs11.enable = true;
> +        abrmd.enable = true;
> +        tctiEnvironment.enable = true;
> +        tctiEnvironment.interface = "tabrmd";

Thanks, this is a **really** helpful writeup. Mind landing it as a comment above this block?
