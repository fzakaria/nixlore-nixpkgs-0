From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.taxi: disable failing tests
Date: Sat, 08 Nov 2025 01:52:18 +0000
Message-ID: <458326.rc2505965508@nixpkgs.nixlore.dev>
In-Reply-To: <458326.rc2497391684@nixpkgs.nixlore.dev>
References: <458326@nixpkgs.nixlore.dev> <458326.rc2497391684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458326#discussion_r2505965508
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/taxi/default.nix b/pkgs/development/python-modules/taxi/default.nix
> @@ -35,6 +35,12 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "taxi" ];
>  
> +  # Broken by https://github.com/NixOS/nixpkgs/pull/448189.

Done — but I have left the link in to the PR that made the change.
