From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Thu, 18 Jun 2026 07:02:04 +0000
Message-ID: <531887.rc3433787975@nixpkgs.nixlore.dev>
In-Reply-To: <531887.rc3412686123@nixpkgs.nixlore.dev>
References: <531887@nixpkgs.nixlore.dev> <531887.rc3412686123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887#discussion_r3433787975
X-GitHub-Login: debtquity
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

@lunagl with vite, there is no runtime option to adjust these variables.

> These constants are defined as global variables during dev and statically replaced at build time to make tree-shaking effective.

[1] https://vite.dev/guide/env-and-mode
