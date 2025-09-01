From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.php-cs-fixer: 3.73.1 -> 3.86.0
Date: Mon, 01 Sep 2025 11:52:47 +0000
Message-ID: <439124.rc2313746086@nixpkgs.nixlore.dev>
In-Reply-To: <439124.patch.275f6b7ccd86@nixpkgs.nixlore.dev>
References: <439124@nixpkgs.nixlore.dev> <439124.patch.275f6b7ccd86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439124#discussion_r2313746086
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/php-cs-fixer/default.nix b/pkgs/development/php-packages/php-cs-fixer/default.nix
> @@ -7,26 +7,23 @@
> [...]
>  
>    doInstallCheck = true;
>    nativeInstallCheckInputs = [ versionCheckHook ];
>    versionCheckProgramArg = "--version";
>  
>    meta = {
> -    broken = lib.versionOlder php.version "8.2" || lib.versionAtLeast php.version "8.4";
>      changelog = "https://github.com/PHP-CS-Fixer/PHP-CS-Fixer/releases/tag/v${finalAttrs.version}";

```suggestion
        broken = lib.versionOlder php.version "8.2";
    changelog = "https://github.com/PHP-CS-Fixer/PHP-CS-Fixer/releases/tag/v${finalAttrs.version}";
```
