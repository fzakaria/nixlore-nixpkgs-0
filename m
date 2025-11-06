From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freecad: improve FEM mesher logic
Date: Thu, 06 Nov 2025 22:27:11 +0000
Message-ID: <458943.rc2501058520@nixpkgs.nixlore.dev>
In-Reply-To: <458943.rc2498014577@nixpkgs.nixlore.dev>
References: <458943@nixpkgs.nixlore.dev> <458943.rc2498014577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458943#discussion_r2501058520
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -129,20 +157,19 @@ freecad-utils.makeCustomizable (
> [...]
> +      "--set COIN_GL_NO_CURRENT_CONTEXT_CHECK 1"
> +      "--prefix PATH : ${lib.makeBinPath externalTools}"
> +      "--prefix PYTHONPATH : ${python3Packages.makePythonPath pythonCoreDeps}"
> +
> +      # use new python netgen bindings instead of shelling to binary
> +      "--add-flag '--set-config'"
> +      "--add-flag UseLegacyNetgen"
> +      "--add-flag 0"

> OpenFile0='--set-config'
OpenFile1=UseLegacyNetgen
OpenFile2=0

That is weird...
