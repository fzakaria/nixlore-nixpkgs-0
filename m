From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhine: init at 0.4.1, river-channel: init at 0.4.1
Date: Fri, 18 Sep 2026 07:03:22 +0000
Message-ID: <563730.rc4044545645@nixpkgs.nixlore.dev>
In-Reply-To: <563730.patch.feaaaaedcf3f@nixpkgs.nixlore.dev>
References: <563730@nixpkgs.nixlore.dev> <563730.patch.feaaaaedcf3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563730#discussion_r4044545645
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rh/rhine/package.nix b/pkgs/by-name/rh/rhine/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  inherit (lib.trivial)
> +    boolToString
> +    ;
> +  zig = zig_0_16;
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "rhine";
> +  version = "0.3.0";

Rhine tagged `0.4.0` a few days ago:

https://codeberg.org/Sivecano/rhine/releases/tag/0.4.0
