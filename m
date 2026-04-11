From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flash-mla: init at 1.0.0-unstable-2026-03-31
Date: Sat, 11 Apr 2026 07:20:34 +0000
Message-ID: <508643.rc3067734625@nixpkgs.nixlore.dev>
In-Reply-To: <508643.patch.37750273c120@nixpkgs.nixlore.dev>
References: <508643@nixpkgs.nixlore.dev> <508643.patch.37750273c120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508643#discussion_r3067734625
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flash-mla/default.nix b/pkgs/development/python-modules/flash-mla/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +  version = "0-unstable-2026-03-31";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "deepseek-ai";
> +    repo = "FlashMLA";
> +    rev = "71c737929f2567bd0a094ae140f8f60f390b1232";
> +    # Using the cutlass git subodules is necessary to get cutlass/util/command_line.h which is not

Why is that? Is it something I just didn’t package correctly? And for all the various uses of cutlass accords the tree, does it even make sense to try using a single version?
