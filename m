From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lean-cli: init at 1.0.233
Date: Wed, 04 Nov 2026 15:50:18 +0000
Message-ID: <582912.rc4469797803@nixpkgs.nixlore.dev>
In-Reply-To: <582912.rc4468975110@nixpkgs.nixlore.dev>
References: <582912@nixpkgs.nixlore.dev> <582912.rc4468975110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582912#discussion_r4469797803
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lean-cli/package.nix b/pkgs/by-name/le/lean-cli/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  };
> +in
> +python3Packages.buildPythonApplication (finalAttrs: {
> +  pname = "lean-cli";
> +  version = "1.0.233";
> +  pyproject = true;
> +
> +  src = fetchPypi {

Now builds from the GitHub tag. The repository's tests run too: 2777 pass.
