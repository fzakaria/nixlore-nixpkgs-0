From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.taxi: disable failing tests
Date: Thu, 06 Nov 2025 04:57:49 +0000
Message-ID: <458326.rc2497391684@nixpkgs.nixlore.dev>
In-Reply-To: <458326.patch.5ff1655c9ed8@nixpkgs.nixlore.dev>
References: <458326@nixpkgs.nixlore.dev> <458326.patch.5ff1655c9ed8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458326#discussion_r2497391684
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/taxi/default.nix b/pkgs/development/python-modules/taxi/default.nix
> @@ -35,6 +35,12 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "taxi" ];
>  
> +  # Broken by https://github.com/NixOS/nixpkgs/pull/448189.

I'd suggest to mention the exact source of the failure in the comment (click version) rather than a link that one would have to open to understand the context.
