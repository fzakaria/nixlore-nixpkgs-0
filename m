From: "RCoeurjoly" <RCoeurjoly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextpnr-xilinx: init at 0.8.2-unstable-2026-02-25
Date: Mon, 02 Mar 2026 20:38:31 +0000
Message-ID: <494173.rc2874563856@nixpkgs.nixlore.dev>
In-Reply-To: <494173.rc2869526065@nixpkgs.nixlore.dev>
References: <494173@nixpkgs.nixlore.dev> <494173.rc2869526065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494173#discussion_r2874563856
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextpnr-xilinx/package.nix b/pkgs/by-name/ne/nextpnr-xilinx/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  version = "0-unstable-2026-02-25";
> +
> +  src = fetchFromGitHub {
> +    owner = "openXC7";
> +    repo = "nextpnr-xilinx";
> +    rev = "72d8217b80cafed22cbac1253a2f23ca1ee10806";
> +    hash = "sha256-W4U+hw4wo3GR3fbtwZ+LH+E61U8PEFoW7uAE4bJUqdg=";
> +    fetchSubmodules = true;

Done and tested locally. Thanks for the suggestion.
