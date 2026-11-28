From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fireperf: init at 0.3.0
Date: Sat, 28 Nov 2026 08:09:40 +0000
Message-ID: <594448.rc4726142354@nixpkgs.nixlore.dev>
In-Reply-To: <594448.patch.ada5f811ab25@nixpkgs.nixlore.dev>
References: <594448@nixpkgs.nixlore.dev> <594448.patch.ada5f811ab25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594448#discussion_r4726142354
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fireperf/package.nix b/pkgs/by-name/fi/fireperf/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "fireperf";
> +  version = "0.3.0";
> +
> +  src = fetchurl {

Why not build it from source 

https://git.ipfire.org/?p=fireperf.git
