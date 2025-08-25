From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flash-attn: init at 2.8.2
Date: Mon, 25 Aug 2025 18:50:57 +0000
Message-ID: <429821.rc2298857291@nixpkgs.nixlore.dev>
In-Reply-To: <429821.r3152646022@nixpkgs.nixlore.dev>
References: <429821@nixpkgs.nixlore.dev> <429821.r3152646022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429821#discussion_r2298857291
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flash-attention/default.nix b/pkgs/development/python-modules/flash-attention/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +  cutlass = fetchFromGitHub {
> +    owner = "NVIDIA";
> +    repo = "cutlass";
> +    tag = "v4.1.0";
> +    hash = "sha256-ZY+6Tg/CC6fqvU764k6QNudYDpY+s8OQklG+1aXQuns=";
> +  };
> +
> +  cuda-common-redist = with cudaPackages; [

Any reason you’re explicitly creating a single tree? IIRC you should be able to build this with the default outputs as well.
