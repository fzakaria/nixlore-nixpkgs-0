From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch sync supportedTorchCudaCapabilities
Date: Thu, 26 Mar 2026 07:56:23 +0000
Message-ID: <499216.rc2993094735@nixpkgs.nixlore.dev>
In-Reply-To: <499216.rc2992693513@nixpkgs.nixlore.dev>
References: <499216@nixpkgs.nixlore.dev> <499216.rc2992693513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499216#discussion_r2993094735
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
> @@ -140,10 +140,9 @@ let
>          "9.0"
>          "9.0a"
>          "10.0"
> -        "10.0"
>          "10.0a"
> -        "10.1"
> -        "10.1a"
> +        "11.0"

Good catch. I fixed the sorting in #502810.
