From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Thu, 18 Jun 2026 07:29:37 +0000
Message-ID: <531887.rc3433946535@nixpkgs.nixlore.dev>
In-Reply-To: <531887.rc3412686123@nixpkgs.nixlore.dev>
References: <531887@nixpkgs.nixlore.dev> <531887.rc3412686123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887#discussion_r3433946535
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart_0_16/webui.nix b/pkgs/by-name/st/stalwart_0_16/webui.nix
> @@ -0,0 +1,81 @@
> [...]
> +  lib,
> +  buildNpmPackage,
> +  gnutar,
> +  stalwart,
> +  fetchFromGitHub,
> +  nix-update-script,
> +  writeText,
> +  prod ? true,

Right, then your code seems reasonable. Sorry for the noise and thanks for informing me!
