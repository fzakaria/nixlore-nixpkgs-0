From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cyclopts: 4.10.2 -> 4.16.0
Date: Sun, 24 May 2026 18:24:04 +0000
Message-ID: <514199.rc3295111631@nixpkgs.nixlore.dev>
In-Reply-To: <514199.rc3295094364@nixpkgs.nixlore.dev>
References: <514199@nixpkgs.nixlore.dev> <514199.rc3295094364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514199#discussion_r3295111631
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cyclopts/default.nix b/pkgs/development/python-modules/cyclopts/default.nix
> @@ -56,32 +61,45 @@ buildPythonPackage (finalAttrs: {
> [...]
> +  # https://github.com/BrianPugh/cyclopts/issues/821
> +  ++ lib.lists.optional (
> +    stdenv.hostPlatform.system == "aarch64-linux"
> +  ) "test_collection_option_repeats";
>  
>    meta = {
> -    description = "Module to create CLIs based on Python type hints";
> +    description = "Intuitive, easy CLIs based on Python type hints";

Reverted, I just copied it from the repository description. It is not a module after all
