From: "Tenshock" <Tenshock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add python audio deps from source
Date: Mon, 14 Sep 2026 12:16:05 +0000
Message-ID: <545786.rc4005010520@nixpkgs.nixlore.dev>
In-Reply-To: <545786.rc4004544773@nixpkgs.nixlore.dev>
References: <545786@nixpkgs.nixlore.dev> <545786.rc4004544773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545786#discussion_r4005010520
X-GitHub-Login: Tenshock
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

done, switched to a pinned GitHub revision matching 0.5.2 and enabled upstream tests. All 1,234 tests pass.
