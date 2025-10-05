From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocp-browser: init at 1.4.0
Date: Sun, 05 Oct 2025 05:50:49 +0000
Message-ID: <447741.rc2404299204@nixpkgs.nixlore.dev>
In-Reply-To: <447741.patch.7015408b3cec@nixpkgs.nixlore.dev>
References: <447741@nixpkgs.nixlore.dev> <447741.patch.7015408b3cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447741#discussion_r2404299204
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/ocp-browser/default.nix b/pkgs/development/tools/ocaml/ocp-browser/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "OCamlPro";
> +    repo = "ocp-index";
> +    rev = version;
> +    hash = "sha256-pv6aBJjRkibISpZEnlfyn72smcYEbZoPQoQH2p/JwH0=";
> +  };
> +

strictDeps = true;
