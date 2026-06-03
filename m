From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulnix: migrate to pyproject
Date: Wed, 03 Jun 2026 05:49:28 +0000
Message-ID: <527104.rc3346216782@nixpkgs.nixlore.dev>
In-Reply-To: <527104.rc3346098066@nixpkgs.nixlore.dev>
References: <527104@nixpkgs.nixlore.dev> <527104.rc3346098066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527104#discussion_r3346216782
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vulnix/package.nix b/pkgs/by-name/vu/vulnix/package.nix
> @@ -9,7 +9,7 @@
>  python3Packages.buildPythonApplication (finalAttrs: {
>    pname = "vulnix";
>    version = "1.12.4";
> -  format = "setuptools";
> +  pyproject = true;

I will change this later, when I am at my computer.
