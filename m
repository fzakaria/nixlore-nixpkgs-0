From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.pymonoprice: init at 0.5
Date: Sun, 27 Jul 2025 14:34:58 +0000
Message-ID: <428764.rc2234012183@nixpkgs.nixlore.dev>
In-Reply-To: <428764.patch.5e84f4cb0f45@nixpkgs.nixlore.dev>
References: <428764@nixpkgs.nixlore.dev> <428764.patch.5e84f4cb0f45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428764#discussion_r2234012183
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymonoprice/default.nix b/pkgs/development/python-modules/pymonoprice/default.nix
> @@ -0,0 +1,44 @@
> +{
> +  lib,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  pyserial,
> +  pyserial-asyncio-fast,
> +  pytestCheckHook,
> +  pythonOlder,

also rm here
