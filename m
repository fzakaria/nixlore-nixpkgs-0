From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verifast: add Darwin support
Date: Sun, 08 Feb 2026 07:20:44 +0000
Message-ID: <429378.rc2778731107@nixpkgs.nixlore.dev>
In-Reply-To: <429378.patch.37e81aa5b5d8@nixpkgs.nixlore.dev>
References: <429378@nixpkgs.nixlore.dev> <429378.patch.37e81aa5b5d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429378#discussion_r2778731107
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/verifast/package.nix b/pkgs/by-name/ve/verifast/package.nix
> @@ -42,25 +44,62 @@ let
> [...]
> +    aarch64-darwin = fetchurl {
> +      url = "https://github.com/verifast/verifast/releases/download/${version}/${pname}-${version}-macos-aarch.tar.gz";
> +      hash = "sha256-/UicTlA4lFRk3OBgcsiS8YtDGmb7R7d6zeVLZo49HV8=";
> +    };
> +    x86_64-darwin = fetchurl {
> +      url = "https://github.com/verifast/verifast/releases/download/${version}/${pname}-${version}-macos.tar.gz";
> +      hash = "sha256-EVYPcnPsERfs2bqVQMbdR6TAv/ChQDrmCZNRl2Qs1Qw=";
> +    };

Worth updating to use `fetchFromGitHub` while we're in here?
