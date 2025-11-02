From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] djv: 2.0.8-unstable-2021-07-31 -> 3.1.1
Date: Sun, 02 Nov 2025 21:43:13 +0000
Message-ID: <455551.rc2485035717@nixpkgs.nixlore.dev>
In-Reply-To: <455551.rc2482750814@nixpkgs.nixlore.dev>
References: <455551@nixpkgs.nixlore.dev> <455551.rc2482750814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455551#discussion_r2485035717
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlrender/package.nix b/pkgs/by-name/tl/tlrender/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +  enableStb ? true,
> +  enablePng ? true,
> +  enableOpenexr ? true,
> +  enableFfmpeg ? true,
> +  enableUsd ? false,
> +  # enableBmd ? false, # Blackmagic Design
> +  # enableQt6 ? false,
> +  # enableQt5 ? false,

If the flags are just idea but are not implemented, then eventually leave a comment explaining what is missing, but in any case, do not leave dead code commented.
