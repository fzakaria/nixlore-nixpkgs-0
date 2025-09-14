From: "ThanePatrol" <ThanePatrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.scancode-toolkit: pre-generate index file
Date: Sun, 14 Sep 2025 03:29:05 +0000
Message-ID: <442675.rc2347098924@nixpkgs.nixlore.dev>
In-Reply-To: <442675.patch.869c176220a1@nixpkgs.nixlore.dev>
References: <442675@nixpkgs.nixlore.dev> <442675.patch.869c176220a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442675#discussion_r2347098924
X-GitHub-Login: ThanePatrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scancode-toolkit/default.nix b/pkgs/development/python-modules/scancode-toolkit/default.nix
> @@ -137,9 +137,9 @@ buildPythonPackage rec {
>  
>    nativeCheckInputs = [ pytestCheckHook ];
>  
> -  # Importing scancode needs a writeable home, and preCheck happens in between
> -  # pythonImportsCheckPhase and pytestCheckPhase.
> +  # Pre-genrating license index (needed as its located in the nix store)

nit: remove "(needed as its located in the nix store)"
