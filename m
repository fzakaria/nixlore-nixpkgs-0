From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch sync supportedTorchCudaCapabilities
Date: Thu, 26 Mar 2026 06:08:17 +0000
Message-ID: <499216.rc2992693513@nixpkgs.nixlore.dev>
In-Reply-To: <499216.patch.427a7c0421c9@nixpkgs.nixlore.dev>
References: <499216@nixpkgs.nixlore.dev> <499216.patch.427a7c0421c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499216#discussion_r2992693513
X-GitHub-Login: kirillrdy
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

should 11 be after 10.3a ?
