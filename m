From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scmpuff: 0.5.0 -> 0.6.0, some quality-of-life changes
Date: Fri, 15 Aug 2025 07:21:57 +0000
Message-ID: <433801.rc2278446589@nixpkgs.nixlore.dev>
In-Reply-To: <433801.patch.e5c971ca68d4@nixpkgs.nixlore.dev>
References: <433801@nixpkgs.nixlore.dev> <433801.patch.e5c971ca68d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433801#discussion_r2278446589
X-GitHub-Login: wolfgangwalther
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

Seems like this fix should be part of the first commit?

Or did that just change with the update?
