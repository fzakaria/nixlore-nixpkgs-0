From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth: add CUDA tests using GPU
Date: Wed, 24 Sep 2025 12:14:01 +0000
Message-ID: <441728.rc2375583870@nixpkgs.nixlore.dev>
In-Reply-To: <441728.rc2373781700@nixpkgs.nixlore.dev>
References: <441728@nixpkgs.nixlore.dev> <441728.rc2373781700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441728#discussion_r2375583870
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xformers/default.nix b/pkgs/development/python-modules/xformers/default.nix
> @@ -31,7 +31,7 @@
>  }:
>  let
>    inherit (torch) cudaCapabilities cudaPackages cudaSupport;
> -  version = "0.0.32.post2";
> +  version = "0.0.30";

No, I have not tried the intermediate releases.
