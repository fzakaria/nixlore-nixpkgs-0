From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: Add crucial packages to the standard shell environment
Date: Wed, 11 Feb 2026 21:09:07 +0000
Message-ID: <489519.rc2795541852@nixpkgs.nixlore.dev>
In-Reply-To: <489519.patch.1b7bce453595@nixpkgs.nixlore.dev>
References: <489519@nixpkgs.nixlore.dev> <489519.patch.1b7bce453595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489519#discussion_r2795541852
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
> @@ -87,6 +88,7 @@ let
>        gnused
>        gnutar
>        gzip
> +      python3

could you provide more details about when exactly this helps? Similar to https://github.com/NixOS/nixpkgs/pull/464436#issuecomment-3807305756
