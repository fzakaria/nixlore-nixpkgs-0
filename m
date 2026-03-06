From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jaspr_cli: init at 0.23.0
Date: Fri, 06 Mar 2026 01:27:22 +0000
Message-ID: <491081.rc2893250971@nixpkgs.nixlore.dev>
In-Reply-To: <491081.patch.a120c9144abc@nixpkgs.nixlore.dev>
References: <491081@nixpkgs.nixlore.dev> <491081.patch.a120c9144abc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491081#discussion_r2893250971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jaspr_cli/package.nix b/pkgs/by-name/ja/jaspr_cli/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    mainProgram = "jaspr";
> +    homepage = "https://jaspr.site";
> +    description = "Command line tools for Jaspr";
> +    longDescription = ''
> +      Command line tools for the Jaspr, a modern web framework for building websites in Dart. Supports SPAs, SSR and SSG.
> +    '';
> +    changelog = "https://pub.dev/packages/jaspr_cli/changelog#${
> +      lib.replaceStrings [ "." ] [ "" ] version

```suggestion
      lib.replaceString "." "" version
```
