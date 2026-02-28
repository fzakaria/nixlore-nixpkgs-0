From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyprland: 2.6.2 -> 3.1.0
Date: Sat, 28 Feb 2026 15:02:39 +0000
Message-ID: <495228.rc2867547425@nixpkgs.nixlore.dev>
In-Reply-To: <495228.patch.fb657cf1ce7d@nixpkgs.nixlore.dev>
References: <495228@nixpkgs.nixlore.dev> <495228.patch.fb657cf1ce7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495228#discussion_r2867547425
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyprland/package.nix b/pkgs/by-name/py/pyprland/package.nix
> @@ -7,14 +7,14 @@
>  
>  python3Packages.buildPythonApplication (finalAttrs: {
>    pname = "pyprland";
> -  version = "2.6.2";
> +  version = "3.1.0";

PR description doesn’t include a changelog link or summary of upstream changes. Since this is a major bump (2.x → 3.x), please link the upstream release notes/changelog and call out any breaking changes so reviewers can assess packaging adjustments (deps, entrypoints, removed modules).
