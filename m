From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init dependencies
Date: Mon, 20 Oct 2025 22:34:29 +0000
Message-ID: <453976.rc2446279948@nixpkgs.nixlore.dev>
In-Reply-To: <453976.patch.2af6de63ab2c@nixpkgs.nixlore.dev>
References: <453976@nixpkgs.nixlore.dev> <453976.patch.2af6de63ab2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453976#discussion_r2446279948
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typesense/default.nix b/pkgs/development/python-modules/typesense/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ requests ];
> +
> +  nativeCheckInputs = [
> +    pkgs.typesense
> +    pkgs.curl

use `inherit (pkgs) typesense curl` in `python-packages.nix`
