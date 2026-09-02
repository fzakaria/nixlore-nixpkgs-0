From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] chickenPackages_6: init at 6.0.0
Date: Wed, 02 Sep 2026 07:56:25 +0000
Message-ID: <552047.rc3911955022@nixpkgs.nixlore.dev>
In-Reply-To: <552047.patch.687bbd190232@nixpkgs.nixlore.dev>
References: <552047@nixpkgs.nixlore.dev> <552047.patch.687bbd190232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552047#discussion_r3911955022
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/common/chicken.nix b/pkgs/development/compilers/chicken/common/chicken.nix
> @@ -4,11 +4,22 @@
> [...]
> -  bootstrap-chicken ? null,
> +  replaceVars,
>    testers,
> +
> +  # Release-specific arguments, supplied by the per-release directory.
> +  version,
> +  hash,
> +  # The egg binary version, which is the name of the egg repository directory

This is not only related to eggs but to all output produced by the compiler.

```suggestion
  # The compiler's binary compatibility version, which is part of the egg repository directory
```
