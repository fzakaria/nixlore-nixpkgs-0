From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-burn: better cudaCapability selection
Date: Mon, 04 May 2026 18:43:35 +0000
Message-ID: <516450.rc3183712918@nixpkgs.nixlore.dev>
In-Reply-To: <516450.rc3182023341@nixpkgs.nixlore.dev>
References: <516450@nixpkgs.nixlore.dev> <516450.rc3182023341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516450#discussion_r3183712918
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-burn/package.nix b/pkgs/by-name/gp/gpu-burn/package.nix
> @@ -18,6 +18,16 @@ let
>      libcublas
>      ;
>    inherit (cudaPackages.flags) cudaCapabilities dropDots isJetsonBuild;
> +  cudaCapability = lib.pipe cudaCapabilities [

> How is that better than inheriting the leafs directly?

Sorry, what I actually didn't like was the singular in `passthru`

> Does that make a difference for a nixpkgs attribute? 

🤷🏿
