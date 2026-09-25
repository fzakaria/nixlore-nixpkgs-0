From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tft-cli: init at 0.0.38
Date: Fri, 25 Sep 2026 08:47:58 +0000
Message-ID: <485993.rc4102817567@nixpkgs.nixlore.dev>
In-Reply-To: <485993.patch.961974268bdd@nixpkgs.nixlore.dev>
References: <485993@nixpkgs.nixlore.dev> <485993.patch.961974268bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485993#discussion_r4102817567
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tf/tft-cli/package.nix b/pkgs/by-name/tf/tft-cli/package.nix
> @@ -0,0 +1,61 @@
> +{
> +  lib,
> +  fetchFromGitLab,
> +  python3Packages,
> +  versionCheckHook,
> +}:
> +
> +python3Packages.buildPythonPackage (finalAttrs: {

```suggestion
python3Packages.buildPythonApplication (finalAttrs: {
```

Should be `buildPythonApplication` since this package is a standalone CLI program (`buildPythonPackage` is used for Python libraries).
