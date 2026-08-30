From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages.kapla: init at 0.4.0
Date: Sun, 30 Aug 2026 15:38:07 +0000
Message-ID: <556069.rc3889787198@nixpkgs.nixlore.dev>
In-Reply-To: <556069.rc3889768532@nixpkgs.nixlore.dev>
References: <556069@nixpkgs.nixlore.dev> <556069.rc3889768532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556069#discussion_r3889787198
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/kapla/default.nix b/pkgs/development/ocaml-modules/kapla/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    repo = "kapla";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-xnPBv/20dH+fyNK6J/qJyyFTizhWfvbl6nUA8JzTRco=";
> +  };
> +
> +  patches = [
> +    # Replace with fetchpatch when https://codeberg.org/eris/kapla/pulls/2 is merged
> +    ./add-rresult-dependency.patch

bad wording, sorry.

i mean use fetchpatch2 on https://codeberg.org/eris/kapla/commit/626b08cfff14cf3727b92e2be239f1edcbbb1e9a.patch instead


i was just wondering if codeberg have *.patch url available like GitHub
