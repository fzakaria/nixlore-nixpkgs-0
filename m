From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mkgmap, mkgmap-splitter: migrate to by-name, modernize
Date: Tue, 10 Feb 2026 18:12:53 +0000
Message-ID: <485710.rc2789504335@nixpkgs.nixlore.dev>
In-Reply-To: <485710.patch.efe94e09427f@nixpkgs.nixlore.dev>
References: <485710@nixpkgs.nixlore.dev> <485710.patch.efe94e09427f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485710#discussion_r2789504335
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mkgmap-splitter/package.nix b/pkgs/by-name/mk/mkgmap-splitter/package.nix
> @@ -7,57 +7,57 @@
> [...]
> +    hash = "sha256-y/pl8kIQ6fiF541ho72LMgJFWJdkUBqPToQGCGmmcfg=";
>    };
>  
>    patches = [
>      # Disable automatic download of dependencies
>      ./build.xml.patch
> -    # Fix func.SolverAndProblemGeneratorTest test
> +    # Fix func.SolverAndProblemGeneratorTest tes

```suggestion
    # Fix func.SolverAndProblemGeneratorTest test
```
