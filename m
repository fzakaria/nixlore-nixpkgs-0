From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg_25_experimental: init at 2.5.24
Date: Wed, 25 Nov 2026 17:51:01 +0000
Message-ID: <515601.rc4698743381@nixpkgs.nixlore.dev>
In-Reply-To: <515601.patch.ec6a1ac48b67@nixpkgs.nixlore.dev>
References: <515601@nixpkgs.nixlore.dev> <515601.patch.ec6a1ac48b67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515601#discussion_r4698743381
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnupg_25_experimental/package.nix b/pkgs/by-name/gn/gnupg_25_experimental/package.nix
> @@ -0,0 +1,240 @@
> [...]
> +    "0018-Avoid-simple-memory-dumps-via-ptrace.patch"
> +    "0019-Disallow-compressed-signatures-and-certificates.patch"
> +    "0020-ssh-agent-emulation-under-systemd-inject-SSH_AUTH_SO.patch"
> +    "0022-gpg-emit-RSA-pubkey-algorithm-when-in-compatibility-.patch"
> +    #"0023-gpg-Reintroduce-openpgp-as-distinct-from-rfc4880.patch"
> +    "0024-gpg-Emit-LibrePGP-material-only-in-compliance-gnupg.patch"
> +    "0025-gpg-gpgconf-list-report-actual-compliance-mode.patch"
> +    #"0026-gpg-Default-to-compliance-openpgp.patch"

Commenting out the `--compliance=openpgp` patch is not optimal, as it breaks compat with other PGP implementations.
