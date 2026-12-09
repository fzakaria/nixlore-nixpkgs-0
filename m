From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] keeper-commander: init at 18.1.12
Date: Wed, 09 Dec 2026 15:55:07 +0000
Message-ID: <599253.rc4859382000@nixpkgs.nixlore.dev>
In-Reply-To: <599253.patch.99e6003998b2@nixpkgs.nixlore.dev>
References: <599253@nixpkgs.nixlore.dev> <599253.patch.99e6003998b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599253#discussion_r4859382000
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209155507.T5APSn7LBriqxpehacbcM-v3Vc3C3y7K8ucdlZoxdw8@z>

> diff --git a/pkgs/development/python-modules/keeper-secrets-manager-core/default.nix b/pkgs/development/python-modules/keeper-secrets-manager-core/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  setuptools,
> +  certifi,
> +  cryptography,
> +  idna,
> +  requests,
> +  urllib3,
> +  pytestCheckHook,
> +}:

```suggestion
{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  
  # buildsystem
  setuptools,
  
  # dependencies
  certifi,
  cryptography,
  idna,
  requests,
  urllib3,
  
  # tests
  pytestCheckHook,
  nix-update-script,
}:
```
Or alphabetic order.
