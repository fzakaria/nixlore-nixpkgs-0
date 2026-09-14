From: "Tenshock" <Tenshock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add python audio deps from source
Date: Mon, 14 Sep 2026 12:18:08 +0000
Message-ID: <545786.rc4005025557@nixpkgs.nixlore.dev>
In-Reply-To: <545786.rc4004555108@nixpkgs.nixlore.dev>
References: <545786@nixpkgs.nixlore.dev> <545786.rc4004555108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545786#discussion_r4005025557
X-GitHub-Login: Tenshock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrnnoise/default.nix b/pkgs/development/python-modules/pyrnnoise/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  version = "0.4.3";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "pengzhendong";
> +    repo = "pyrnnoise";
> +    rev = "a4edc697a2f475dcdac14c453d7c06eebbd06b33";
> +    fetchSubmodules = true;

Yes, better indeed! I switched to nixpkgs’ rnnoise and patched the bindings to load its shared library.
