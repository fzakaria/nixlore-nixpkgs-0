From: "Aceroph" <Aceroph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eiffel-studio-bin: init into 19.05
Date: Mon, 01 Sep 2025 21:35:06 +0000
Message-ID: <438978.rc2314588130@nixpkgs.nixlore.dev>
In-Reply-To: <438978.rc2314584530@nixpkgs.nixlore.dev>
References: <438978@nixpkgs.nixlore.dev> <438978.rc2314584530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438978#discussion_r2314588130
X-GitHub-Login: Aceroph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eiffel-studio-bin/package.nix b/pkgs/by-name/ei/eiffel-studio-bin/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  lib,
> +  makeWrapper,
> +  stdenv,
> +  xorg,
> +  build ? "103187",
> +  libraries ? [ ],
> +  platform ? "linux-x86-64",
> +  version ? "19.05",

what does FOD mean? as for build, platform, version and libraries, they should be attrs?
