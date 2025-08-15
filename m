From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scmpuff: 0.5.0 -> 0.6.0, some quality-of-life changes
Date: Fri, 15 Aug 2025 13:33:35 +0000
Message-ID: <433801.rc2279000718@nixpkgs.nixlore.dev>
In-Reply-To: <433801.rc2278446589@nixpkgs.nixlore.dev>
References: <433801@nixpkgs.nixlore.dev> <433801.rc2278446589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433801#discussion_r2279000718
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scmpuff/package.nix b/pkgs/by-name/sc/scmpuff/package.nix
> @@ -5,34 +5,42 @@
> [...]
>    ];
>  
> +  strictDeps = true;
> +
>    doInstallCheck = true;
>    nativeInstallCheckInputs = [ versionCheckHook ];
> -  versionCheckProgramArg = "version";
> +  versionCheckProgramArg = "--version";

It changed with the update to 0.6.0. (That's also why the tests in https://github.com/NixOS/nixpkgs/pull/429689 were failing, FWIW.)
