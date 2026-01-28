From: "eureka-cpu" <eureka-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cmdliner: 1.1.0 -> 2.1.0
Date: Wed, 28 Jan 2026 14:27:34 +0000
Message-ID: <484414.rc2736902119@nixpkgs.nixlore.dev>
In-Reply-To: <484414.rc2735361013@nixpkgs.nixlore.dev>
References: <484414@nixpkgs.nixlore.dev> <484414.rc2735361013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484414#discussion_r2736902119
X-GitHub-Login: eureka-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cmdliner/default.nix b/pkgs/development/ocaml-modules/cmdliner/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  stdenv,
> +  fetchurl,
> +  ocaml,
> +  version ?
> +    # The 2.1.0 release is compatible with OCaml >= 4.08. To avoid breaking packages, the requirement is set to the latest release.
> +    # In general, it's better to specify versions explicitly to avoid breaking packages, ie. use ocamlPackages.cmdliner_X_X.
> +    if lib.versionAtLeast ocaml.version "5.4.0" then
> +      "2.1.0"

I am, I just didn't push the commit I was working on yesterday.
