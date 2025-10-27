From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.mirage-ptime: 5.1.0 -> 5.2.0
Date: Mon, 27 Oct 2025 17:07:12 +0000
Message-ID: <455179.rc2466437300@nixpkgs.nixlore.dev>
In-Reply-To: <455179.rc2460568633@nixpkgs.nixlore.dev>
References: <455179@nixpkgs.nixlore.dev> <455179.rc2460568633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455179#discussion_r2466437300
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/http-mirage-client/default.nix b/pkgs/development/ocaml-modules/http-mirage-client/default.nix
> @@ -12,15 +12,19 @@
> [...]
> +  __darwinAllowLocalNetworking = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "robur-coop";
> +    repo = "http-mirage-client";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-p+EWYjN2L6cDEAU3qARABIuKj/T6jHWagVlUzPTLBAc=";
>    };

Released tarballs include correct version information. You can spot the issue by running `ocamlfind list`.
