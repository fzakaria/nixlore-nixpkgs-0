From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Mon, 11 May 2026 18:33:53 +0000
Message-ID: <514876.rc3221249374@nixpkgs.nixlore.dev>
In-Reply-To: <514876.rc3221153044@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.rc3221153044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3221249374
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frobby/package.nix b/pkgs/by-name/fr/frobby/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "Macaulay2";
> +    repo = "frobby";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-aCNh73OAN7WT1xJWz8/v4wG3jwdIrAiKf0l6vya5QzU=";
> +  };
> +

Maybe it does, but on my machine (NixOS 25.11), if I force `stdenv = clangStdenv`, I get `unrecognised option: -install_name` when I try to build with this hook added.
