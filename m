From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adlplug: fix cmake 4 compatibility
Date: Thu, 09 Oct 2025 20:55:10 +0000
Message-ID: <450403.rc2417938729@nixpkgs.nixlore.dev>
In-Reply-To: <450403.patch.b1e28ccd61d8@nixpkgs.nixlore.dev>
References: <450403@nixpkgs.nixlore.dev> <450403.patch.b1e28ccd61d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450403#discussion_r2417938729
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adlplug/package.nix b/pkgs/by-name/ad/adlplug/package.nix
> @@ -52,6 +53,21 @@ stdenv.mkDerivation {
> [...]
> +  '';
> +
> +  patches = [
> +    # fix for CMake v4, PR upstreams
> +    (fetchpatch {
> +      url = "https://github.com/jpcima/ADLplug/commit/17228e7435f0c3e4244fb8853835538807ca7505.patch";
> +      hash = "sha256-Q1qXbbG7T13rS78nH0CDHN06OXVJsdGD+FZctcDf9wc=";
> +    })

No.

> Please submit this as a PR to upstream anyway - […] - and __**vendor the patch**__.

https://github.com/NixOS/nixpkgs/blob/674afd2dcb789e1506f191a7e775db882d8a1157/pkgs/README.md#vendoring-patches
