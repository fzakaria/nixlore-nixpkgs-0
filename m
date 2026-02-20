From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.kaleido: 0.2.1 -> 1.1.0
Date: Fri, 20 Feb 2026 05:28:34 +0000
Message-ID: <455432.rc2831450514@nixpkgs.nixlore.dev>
In-Reply-To: <455432.patch.a2fd3e183c4d@nixpkgs.nixlore.dev>
References: <455432@nixpkgs.nixlore.dev> <455432.patch.a2fd3e183c4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455432#discussion_r2831450514
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/choreographer/default.nix b/pkgs/development/python-modules/choreographer/default.nix
> @@ -0,0 +1,186 @@
> [...]
> +    hash = "sha256-bhKDWTO8uHt/igxAgnOc2JU6Z9sMrZoGMLcJaEdbXF0=";
> +  };
> +
> +  # TODO: This seems rather fragile and it would be good to be able to upstream some build options to avoid having to do this
> +  patches = [
> +    (replaceVars ./nixpkgs-chromium.patch {
> +      # ungoogled-chromium works just as well
> +      chromium_bin = lib.getExe ungoogled-chromium;

We should just use a headless chromium
