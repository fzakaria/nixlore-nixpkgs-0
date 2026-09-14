From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add python audio deps from source
Date: Mon, 14 Sep 2026 11:08:09 +0000
Message-ID: <545786.rc4004544773@nixpkgs.nixlore.dev>
In-Reply-To: <545786.patch.d99e6ace43c2@nixpkgs.nixlore.dev>
References: <545786@nixpkgs.nixlore.dev> <545786.patch.d99e6ace43c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545786#discussion_r4004544773
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/audiolab/default.nix b/pkgs/development/python-modules/audiolab/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "audiolab";
> +  version = "0.5.2";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit (finalAttrs) pname version;

Please fetch from github to be able to run the tests https://github.com/pengzhendong/audiolab/tree/master/tests
