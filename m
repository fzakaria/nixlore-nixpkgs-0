From: "aaronsox" <aaronsox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.xai-sdk: init at 1.11.0
Date: Sun, 22 Feb 2026 18:29:45 +0000
Message-ID: <489510.rc2838350436@nixpkgs.nixlore.dev>
In-Reply-To: <489510.rc2835709112@nixpkgs.nixlore.dev>
References: <489510@nixpkgs.nixlore.dev> <489510.rc2835709112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489510#discussion_r2838350436
X-GitHub-Login: aaronsox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xai-sdk/default.nix b/pkgs/development/python-modules/xai-sdk/default.nix
> @@ -0,0 +1,72 @@
> +{
> +  lib,
> +  buildPythonPackage,
> +  fetchPypi,
> +  pythonRelaxDepsHook,

xai-sdk declares opentelemetry-sdk>=1.36.0,<2. Without the pythonRuntimeDepsCheckHook phase fails because 1.34.0 doesn't satisfy >=1.36.0
