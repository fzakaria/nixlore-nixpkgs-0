From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eask-cli: 0.12.8 -> 0.12.9, versionCheckHook, finalAttrs
Date: Tue, 24 Feb 2026 17:44:58 +0000
Message-ID: <493394.rc2848658870@nixpkgs.nixlore.dev>
In-Reply-To: <493394.rc2843421866@nixpkgs.nixlore.dev>
References: <493394@nixpkgs.nixlore.dev> <493394.rc2843421866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493394#discussion_r2848658870
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/eask-cli/package.nix b/pkgs/by-name/ea/eask-cli/package.nix
> @@ -2,25 +2,30 @@
> [...]
>    };
>  
> -  npmDepsHash = "sha256-U/VKtefL31FNYUegt8+Qg2jM6fx4cX660UcNqGsWMOc=";
> +  npmDepsHash = "sha256-Xj68un97I8xtAY3RXEq8PNC8ZOZ+NWg6SblnmKzHGMo=";
>  
>    dontBuild = true;
>  
> +  nativeInstallCheckInputs = [

Looks good now:
```
Running phase: installCheckPhase
Executing versionCheckPhase
Successfully managed to find version 0.12.9 in the output of the command /nix/store/c5b1j9ssvgxnhk3m92ay7pba0k7nnxgq-eask-cli-0.12.9/bin/eask --version
0.12.9
Finished versionCheckPhase
```
