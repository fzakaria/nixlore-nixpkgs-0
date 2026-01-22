From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.httpcats: init at 0.1.0
Date: Thu, 22 Jan 2026 14:43:58 +0000
Message-ID: <482050.rc2717207960@nixpkgs.nixlore.dev>
In-Reply-To: <482050.patch.d383c1e62c41@nixpkgs.nixlore.dev>
References: <482050@nixpkgs.nixlore.dev> <482050.patch.d383c1e62c41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482050#discussion_r2717207960
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/httpcats/default.nix b/pkgs/development/ocaml-modules/httpcats/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    owner = "robur-coop";
> +    repo = "httpcats";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-t3gSfv73XYntle1dd4k9bv893pGStk1NHz62mAvcHAs=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    miou

This is technically not needed according to the `META` file but I guess it will be propagated by another package anyway so might as well keep it.
