From: "Aceroph" <Aceroph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eiffel-studio-bin: init into 19.05
Date: Tue, 02 Sep 2025 01:28:14 +0000
Message-ID: <438978.rc2314729623@nixpkgs.nixlore.dev>
In-Reply-To: <438978.rc2314584530@nixpkgs.nixlore.dev>
References: <438978@nixpkgs.nixlore.dev> <438978.rc2314584530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438978#discussion_r2314729623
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

also, if i want to use `version` in the fetch url, should i use `let ... in + inherit` or `rec`? Right now I've use the former, im waiting for confirmation before pushing
