From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydantic-yaml: init at 1.8.0
Date: Mon, 22 Jun 2026 11:55:33 +0000
Message-ID: <534224.rc3451979609@nixpkgs.nixlore.dev>
In-Reply-To: <534224.patch.dadc0eb89d5d@nixpkgs.nixlore.dev>
References: <534224@nixpkgs.nixlore.dev> <534224.patch.dadc0eb89d5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534224#discussion_r3451979609
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-yaml/default.nix b/pkgs/development/python-modules/pydantic-yaml/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  # test dependencies
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "pydantic-yaml";
> +  version = "1.8.0";

How does the versioning work? Github seems to list 1.7.0 as latest release from yesterday 👀

https://github.com/user-attachments/assets/ecfd307c-ae75-4180-8cda-0e07f6d5291a

Also listed as latest version in pypi

https://github.com/user-attachments/assets/bc680a24-e96c-487a-af81-feb86c20baf9
