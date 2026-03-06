From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono_repo: init at 6.6.3
Date: Fri, 06 Mar 2026 01:16:05 +0000
Message-ID: <491085.rc2893207715@nixpkgs.nixlore.dev>
In-Reply-To: <491085.patch.520cd2c1b207@nixpkgs.nixlore.dev>
References: <491085@nixpkgs.nixlore.dev> <491085.patch.520cd2c1b207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491085#discussion_r2893207715
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mono_repo/package.nix b/pkgs/by-name/mo/mono_repo/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  passthru.updateScript = lib.getExe (callPackage ./update.nix { });
> +
> +  meta = {
> +    mainProgram = "mono_repo";
> +    homepage = "https://dart.dev/tools/mono_repo";
> +    description = "CLI tools to make it easier to manage a single source repository containing multiple Dart packages.";
> +    changelog = "https://pub.dev/packages/mono_repo/changelog#${
> +      lib.replaceStrings [ "." ] [ "" ] version

```suggestion
      lib.replaceString "." "" version
```
