From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llmster: init at 0.0.5-2
Date: Thu, 05 Feb 2026 00:26:54 +0000
Message-ID: <485978.rc2766523242@nixpkgs.nixlore.dev>
In-Reply-To: <485978.patch.a9a048bc4aa7@nixpkgs.nixlore.dev>
References: <485978@nixpkgs.nixlore.dev> <485978.patch.a9a048bc4aa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485978#discussion_r2766523242
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llmster/package.nix b/pkgs/by-name/ll/llmster/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +  '';
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +    writableTmpDirAsHomeHook
> +  ];
> +  versionCheckKeepEnvironment = [ "HOME" ];
> +  versionCheckProgramArg = "--version";

```suggestion
```
That's the default now :)
