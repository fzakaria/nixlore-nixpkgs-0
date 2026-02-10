From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mkgmap, mkgmap-splitter: migrate to by-name, modernize
Date: Tue, 10 Feb 2026 19:21:44 +0000
Message-ID: <485710.rc2789801635@nixpkgs.nixlore.dev>
In-Reply-To: <485710.rc2789504335@nixpkgs.nixlore.dev>
References: <485710@nixpkgs.nixlore.dev> <485710.rc2789504335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485710#discussion_r2789801635
X-GitHub-Login: qweered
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

omg, typos
