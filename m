From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] birdnet-analyzer: init at 2.4.0-unstable-2026-06-12
Date: Wed, 24 Jun 2026 16:35:12 +0000
Message-ID: <520144.rc3468715932@nixpkgs.nixlore.dev>
In-Reply-To: <520144.rc3291584345@nixpkgs.nixlore.dev>
References: <520144@nixpkgs.nixlore.dev> <520144.rc3291584345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520144#discussion_r3468715932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/birdnet/default.nix b/pkgs/development/python-modules/birdnet/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  doCheck = false;
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  checkInputs = [
> +    pytest-cov

pytest-cov-stub just eats all the options without actually measuring and slowing down the test execution.
