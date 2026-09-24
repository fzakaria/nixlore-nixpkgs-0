From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/testing: support container-only nspawn nixos tests on darwin
Date: Thu, 24 Sep 2026 08:41:32 +0000
Message-ID: <563416.rc4091597392@nixpkgs.nixlore.dev>
In-Reply-To: <563416.rc4091585436@nixpkgs.nixlore.dev>
References: <563416@nixpkgs.nixlore.dev> <563416.rc4091585436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563416#discussion_r4091597392
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/nspawn-in-qemu.nix b/nixos/lib/testing/nspawn-in-qemu.nix
> @@ -0,0 +1,55 @@
> [...]
> +  config,
> +  hostPkgs,
> +  lib,
> +  ...
> +}:
> +let
> +  runInQemu = (
> +    # Could it be useful on linux without `uid-range` builders?..

just noted below that you increase the ram there.
