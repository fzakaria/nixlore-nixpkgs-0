From: "AlJohri" <AlJohri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] awscli2: 2.36.31 -> 2.39.3
Date: Sat, 07 Nov 2026 02:37:52 +0000
Message-ID: <581111.rc4499654634@nixpkgs.nixlore.dev>
In-Reply-To: <581111.rc4499466522@nixpkgs.nixlore.dev>
References: <581111@nixpkgs.nixlore.dev> <581111.rc4499466522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581111#discussion_r4499654634
X-GitHub-Login: AlJohri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awscli2/package.nix b/pkgs/by-name/aw/awscli2/package.nix
> @@ -190,7 +206,7 @@ py.pkgs.buildPythonApplication rec {
>        # Excludes 1.x versions from the Github tags list
>        extraArgs = [
>          "--version-regex"
> -        "^(2\\.(.*))"

Split into its own commit: https://github.com/NixOS/nixpkgs/pull/581111/commits/90b3068af
