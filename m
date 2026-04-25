From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gymnasium: 1.2.3 -> 1.3.0
Date: Sat, 25 Apr 2026 21:59:43 +0000
Message-ID: <513131.rc3142638243@nixpkgs.nixlore.dev>
In-Reply-To: <513131.rc3140787462@nixpkgs.nixlore.dev>
References: <513131@nixpkgs.nixlore.dev> <513131.rc3140787462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513131#discussion_r3142638243
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stable-baselines3/default.nix b/pkgs/development/python-modules/stable-baselines3/default.nix
> @@ -24,6 +24,7 @@ buildPythonPackage (finalAttrs: {
>    pname = "stable-baselines3";
>    version = "2.8.0";
>    pyproject = true;
> +  __structuredAttrs = true;

As per the [documentation](https://nix.dev/manual/nix/2.34/language/advanced-attributes#adv-attr-structuredAttrs):
> If the special attribute __structuredAttrs is set to true, the other derivation attributes are serialised into a file in JSON format.

Its use is encouraged in nixpkgs, and now enforced for all new packages
