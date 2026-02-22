From: "aaronsox" <aaronsox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.xai-sdk: init at 1.11.0
Date: Sun, 22 Feb 2026 19:06:24 +0000
Message-ID: <489510.rc2838386102@nixpkgs.nixlore.dev>
In-Reply-To: <489510.rc2835709112@nixpkgs.nixlore.dev>
References: <489510@nixpkgs.nixlore.dev> <489510.rc2835709112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489510#discussion_r2838386102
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

https://github.com/xai-org/xai-sdk-python/blob/v1.7.0/pyproject.toml

requires-python = ">=3.10"
dependencies = [
  "grpcio>=1.72.1,<2",
  "protobuf>=5.29.4,<7",
  "googleapis-common-protos>=1.65.0,<2",
  "pydantic>=2.5.3,<3",
  "requests>=2.31.0,<3",
  "aiohttp>=3.8.6,<4",
  "packaging>=25.0,<26",
  "opentelemetry-sdk>=1.36.0,<2",
]
