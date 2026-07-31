From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] colibri2: init at 0.6
Date: Fri, 31 Jul 2026 08:47:47 +0000
Message-ID: <535648.rc3689216166@nixpkgs.nixlore.dev>
In-Reply-To: <535648.rc3688252311@nixpkgs.nixlore.dev>
References: <535648@nixpkgs.nixlore.dev> <535648.rc3688252311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535648#discussion_r3689216166
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/flint/default.nix b/pkgs/development/ocaml-modules/flint/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "bobot";
> +    repo = "ocaml-flint";
> +    tag = finalAttrs.version;
> +    hash = "sha256-VEAyLKXH7SNnoSML4uFV2b4vI93+Tar7ZhBW1oqFQCM=";
> +  };

Ohhhh right, how did you find out?
