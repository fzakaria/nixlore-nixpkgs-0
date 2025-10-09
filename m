From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adlplug: fix cmake 4 compatibility
Date: Thu, 09 Oct 2025 21:08:26 +0000
Message-ID: <450403.rc2417963655@nixpkgs.nixlore.dev>
In-Reply-To: <450403.rc2417938729@nixpkgs.nixlore.dev>
References: <450403@nixpkgs.nixlore.dev> <450403.rc2417938729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450403#discussion_r2417963655
X-GitHub-Login: SkohTV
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

I misunderstood the word "vendor", mb, thanks for pointing me in the right direction
