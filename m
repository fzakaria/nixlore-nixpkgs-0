From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lean-cli: init at 1.0.233
Date: Fri, 13 Nov 2026 19:03:26 +0000
Message-ID: <582912.rc4567433933@nixpkgs.nixlore.dev>
In-Reply-To: <582912.patch.b5a7e0d009fc@nixpkgs.nixlore.dev>
References: <582912@nixpkgs.nixlore.dev> <582912.patch.b5a7e0d009fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582912#discussion_r4567433933
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quantconnect-stubs/default.nix b/pkgs/development/python-modules/quantconnect-stubs/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "quantconnect-stubs";
> +  version = "18228";
> +  pyproject = true;
> +
> +  src = fetchPypi {

Can't we fetch this from the primary source?
