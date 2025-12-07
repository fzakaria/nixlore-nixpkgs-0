From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bugwarrior: 1.8.0 -> 2.0.0
Date: Sun, 07 Dec 2025 18:19:45 +0000
Message-ID: <465130.rc2596498593@nixpkgs.nixlore.dev>
In-Reply-To: <465130.r3549478008@nixpkgs.nixlore.dev>
References: <465130@nixpkgs.nixlore.dev> <465130.r3549478008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465130#discussion_r2596498593
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bugwarrior/package.nix b/pkgs/by-name/bu/bugwarrior/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  fetchFromGitHub,
> +  taskwarrior3,
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "bugwarrior";
> +  version = "2.0.0";
> +  disabled = python3.pythonOlder "3.10";

```suggestion
```
