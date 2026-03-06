From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart_frog_cli: init at 1.2.14
Date: Fri, 06 Mar 2026 01:25:40 +0000
Message-ID: <491078.rc2893244330@nixpkgs.nixlore.dev>
In-Reply-To: <491078.patch.8d12ed00a0a9@nixpkgs.nixlore.dev>
References: <491078@nixpkgs.nixlore.dev> <491078.patch.8d12ed00a0a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491078#discussion_r2893244330
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dart_frog_cli/package.nix b/pkgs/by-name/da/dart_frog_cli/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    mainProgram = "dart_frog";
> +    homepage = "https://dart-frog.dev";
> +    description = "Command line tools for Dart Frog";
> +    longDescription = ''
> +      The official command line interface for Dart Frog — a fast, minimalistic backend framework for Dart.
> +    '';
> +    changelog = "https://pub.dev/packages/dart_frog_cli/changelog#${
> +      lib.replaceStrings [ "." ] [ "" ] version

```suggestion
      lib.replaceString "." "" version
```
