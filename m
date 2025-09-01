From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.php-cs-fixer: 3.73.1 -> 3.86.0
Date: Mon, 01 Sep 2025 13:53:04 +0000
Message-ID: <439124.rc2314028943@nixpkgs.nixlore.dev>
In-Reply-To: <439124.rc2313746086@nixpkgs.nixlore.dev>
References: <439124@nixpkgs.nixlore.dev> <439124.rc2313746086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439124#discussion_r2314028943
X-GitHub-Login: patka-123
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

Hmm, weird that it breaks somehow here... I'm not in the mood to try to fix it though, so added the suggestion.

Thanks for catching it!
