From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sss: init at 2.9.7
Date: Fri, 26 Sep 2025 10:09:51 +0000
Message-ID: <443378.rc2381801423@nixpkgs.nixlore.dev>
In-Reply-To: <443378.patch.e2a48113dd1b@nixpkgs.nixlore.dev>
References: <443378@nixpkgs.nixlore.dev> <443378.patch.e2a48113dd1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443378#discussion_r2381801423
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sss/default.nix b/pkgs/development/python-modules/sss/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  # tests
> +  pytestCheckHook,
> +}:
> +
> +let
> +  sssdForPython = sssd.override {
> +    python3 = python;

why is this necessary ? python evals to python3 here
