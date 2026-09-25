From: "mhdask" <mhdask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastapi-storages: init at 0.5.0
Date: Fri, 25 Sep 2026 22:19:53 +0000
Message-ID: <558049.rc4109089702@nixpkgs.nixlore.dev>
In-Reply-To: <558049.rc4066159018@nixpkgs.nixlore.dev>
References: <558049@nixpkgs.nixlore.dev> <558049.rc4066159018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558049#discussion_r4109089702
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastapi-storages/default.nix b/pkgs/development/python-modules/fastapi-storages/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +buildPythonPackage (finalAttrs: {
> +  pname = "fastapi-storages";
> +  version = "0.5.0";
> +  pyproject = true;
> +  src = fetchFromGitHub {
> +    owner = "smithyhq";
> +    repo = "fastapi-storages";
> +    tag = "${finalAttrs.version}";

Should be fixed now :)
