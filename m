From: "aaronsox" <aaronsox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.xai-sdk: init at 1.11.0
Date: Wed, 18 Feb 2026 00:47:21 +0000
Message-ID: <489510.rc2819769854@nixpkgs.nixlore.dev>
In-Reply-To: <489510.rc2814979035@nixpkgs.nixlore.dev>
References: <489510@nixpkgs.nixlore.dev> <489510.rc2814979035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489510#discussion_r2819769854
X-GitHub-Login: aaronsox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xai-sdk/default.nix b/pkgs/development/python-modules/xai-sdk/default.nix
> @@ -0,0 +1,85 @@
> +{
> +  lib,
> +  buildPythonPackage,
> +  fetchPypi,
> +  pythonRelaxDepsHook,

Kept as we still need to relax grpcio and opentelemetry-sdk per your suggestion. If #489017 merges first, we can drop it later.
