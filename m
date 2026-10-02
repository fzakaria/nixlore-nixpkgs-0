From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cline: init at 3.0.65
Date: Fri, 02 Oct 2026 08:56:46 +0000
Message-ID: <568905.rc4164256464@nixpkgs.nixlore.dev>
In-Reply-To: <568905.rc4153151668@nixpkgs.nixlore.dev>
References: <568905@nixpkgs.nixlore.dev> <568905.rc4153151668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568905#discussion_r4164256464
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cline/package.nix b/pkgs/by-name/cl/cline/package.nix
> @@ -0,0 +1,286 @@
> [...]
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +    writableTmpDirAsHomeHook
> +    inetutils
> +  ];
> +  versionCheckProgramArg = "--version";
> +  versionCheckKeepEnvironment = "HOME PATH";

Also these are just warnings, right? The build seems to succeed and both `hostname` and the `head` binary are standard packages available on every system. Plus they can be provided by different packages.
