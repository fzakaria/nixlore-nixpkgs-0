From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nspawn: skip root-only operations for `switch-to-configuration` in nspawn driver
Date: Wed, 24 Jun 2026 14:45:06 +0000
Message-ID: <533439.rc3467989151@nixpkgs.nixlore.dev>
In-Reply-To: <533439.patch.a7442b6929ee@nixpkgs.nixlore.dev>
References: <533439@nixpkgs.nixlore.dev> <533439.patch.a7442b6929ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533439#discussion_r3467989151
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nspawn-activation.nix b/nixos/tests/nspawn-activation.nix
> @@ -1,54 +1,26 @@
> [...]
> +# invoked, and the specialisation can be switched into.
>  { ... }:
>  {
>    name = "nspawn-activation";
>  
> -  # nspawn tests need uid-range / /dev/net/tun, not available on Hydra by
> -  # default (mirrors nixos/tests/nixos-test-driver/containers.nix).
> +  # nspawn tests need uid-range, not available on Hydra by default

Is this the case?
