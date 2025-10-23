From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msgpack-tools: Fix build
Date: Thu, 23 Oct 2025 07:20:47 +0000
Message-ID: <454597.rc2454162315@nixpkgs.nixlore.dev>
In-Reply-To: <454597.rc2453972128@nixpkgs.nixlore.dev>
References: <454597@nixpkgs.nixlore.dev> <454597.rc2453972128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454597#discussion_r2454162315
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msgpack-tools/package.nix b/pkgs/by-name/ms/msgpack-tools/package.nix
> @@ -1,51 +1,64 @@
> [...]
> -
> -stdenv.mkDerivation rec {
> +let
> +  mpack = fetchurl {
> +    url = "https://github.com/ludocode/mpack/archive/df17e83f0fa8571b9cd0d8ccf38144fa90e244d1.tar.gz";
> +    hash = "sha256-hyiXygbAHnNgF4TIg+DemBvtdBnSgJ7fAhknVuL+T/c=";
> +  };
> +in

Thank you. Done.
