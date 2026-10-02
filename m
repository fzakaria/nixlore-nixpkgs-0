From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/testing: support container-only nspawn nixos tests on darwin
Date: Fri, 02 Oct 2026 22:09:42 +0000
Message-ID: <563416.rc4170234851@nixpkgs.nixlore.dev>
In-Reply-To: <563416.patch.d6c82714075f@nixpkgs.nixlore.dev>
References: <563416@nixpkgs.nixlore.dev> <563416.patch.d6c82714075f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563416#discussion_r4170234851
X-GitHub-Login: jfly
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

Neat idea!
