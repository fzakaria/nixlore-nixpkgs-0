From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nemorosa: init at 0.3.0
Date: Wed, 15 Oct 2025 12:42:52 +0000
Message-ID: <451915.rc2432416002@nixpkgs.nixlore.dev>
In-Reply-To: <451915.rc2432155792@nixpkgs.nixlore.dev>
References: <451915@nixpkgs.nixlore.dev> <451915.rc2432155792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451915#discussion_r2432416002
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nemorosa/package.nix b/pkgs/by-name/ne/nemorosa/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  python3Packages,
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "nemorosa";
> +  version = "0.2.0";

It requires a version of `uv_build` that is newer than the one packaged on nixpkgs.

I'm surprised `pythonRelaxDepsHook` doesn't relax that constraint as well...
