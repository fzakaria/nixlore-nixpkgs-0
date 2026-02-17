From: "robertjakub" <robertjakub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiotools: init at 2.2.3
Date: Tue, 17 Feb 2026 16:08:44 +0000
Message-ID: <490797.rc2817846067@nixpkgs.nixlore.dev>
In-Reply-To: <490797.rc2813753870@nixpkgs.nixlore.dev>
References: <490797@nixpkgs.nixlore.dev> <490797.rc2813753870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490797#discussion_r2817846067
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiotools/default.nix b/pkgs/development/python-modules/aiotools/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "achimnol";
> +    repo = "aiotools";
> +    rev = version;
> +    hash = "sha256-uIG3JPqep4NGtZa7Qo8SOK9Ca1GNKyuBasFtwR9oG8U=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools-scm ];

also added `pytest-asyncio` to build-system as required when doing test with `pytestCheckHook `
