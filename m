From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocp-browser: init at 1.4.0
Date: Tue, 21 Oct 2025 18:27:17 +0000
Message-ID: <447741.rc2449315125@nixpkgs.nixlore.dev>
In-Reply-To: <447741.rc2448106488@nixpkgs.nixlore.dev>
References: <447741@nixpkgs.nixlore.dev> <447741.rc2448106488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447741#discussion_r2449315125
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/ocp-browser/default.nix b/pkgs/development/tools/ocaml/ocp-browser/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    tag = version;
> +    hash = "sha256-pv6aBJjRkibISpZEnlfyn72smcYEbZoPQoQH2p/JwH0=";
> +  };
> +
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [ cppo ];
> +  buildInputs = [

It could be nice if splitting a package into bin/lib outputs were handled generically by `buildDunePackage`.
