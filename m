From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.monty: 2025.3.3 -> 2026.7.16
Date: Wed, 19 Aug 2026 07:19:10 +0000
Message-ID: <554003.rc3810859258@nixpkgs.nixlore.dev>
In-Reply-To: <554003.patch.5966a2c06bc9@nixpkgs.nixlore.dev>
References: <554003@nixpkgs.nixlore.dev> <554003.patch.5966a2c06bc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554003#discussion_r3810859258
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/monty/default.nix b/pkgs/development/python-modules/monty/default.nix
> @@ -110,9 +109,12 @@ buildPythonPackage rec {
>        standard library. Examples include useful utilities like transparent support for zipped files, useful design
>        patterns such as singleton and cached_class, and many more.
>      ";
> -    homepage = "https://github.com/materialsvirtuallab/monty";
> -    changelog = "https://github.com/materialsvirtuallab/monty/releases/tag/${src.tag}";
> +    homepage = "https://github.com/materialyzeai/monty";
> +    changelog = "https://github.com/materialyzeai/monty/releases/tag/${src.tag}";

```suggestion
    changelog = "https://github.com/materialyzeai/monty/releases/tag/${finalAttrs.src.tag}";
```
