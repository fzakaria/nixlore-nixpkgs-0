From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiomysql: cleanup, fix
Date: Sat, 08 Aug 2026 23:59:32 +0000
Message-ID: <550649.rc3742018240@nixpkgs.nixlore.dev>
In-Reply-To: <550649.patch.420dfdd437ee@nixpkgs.nixlore.dev>
References: <550649@nixpkgs.nixlore.dev> <550649.patch.420dfdd437ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550649#discussion_r3742018240
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiomysql/default.nix b/pkgs/development/python-modules/aiomysql/default.nix
> @@ -2,31 +2,41 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail \
> +        "setuptools_scm[toml] >= 7, < 10" \
> +        "setuptools_scm[toml]"
> +  '';
> +
>    nativeBuildInputs = [

`build-system` :D
