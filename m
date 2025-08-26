From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multiqc: 1.29 -> 1.30
Date: Tue, 26 Aug 2025 18:58:23 +0000
Message-ID: <433130.rc2301868675@nixpkgs.nixlore.dev>
In-Reply-To: <433130.patch.cea6a8bfa5db@nixpkgs.nixlore.dev>
References: <433130@nixpkgs.nixlore.dev> <433130.patch.cea6a8bfa5db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433130#discussion_r2301868675
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multiqc/package.nix b/pkgs/by-name/mu/multiqc/package.nix
> @@ -63,19 +65,15 @@ python3Packages.buildPythonApplication rec {
> [...]
>  
>    optional-dependencies = {
>      dev = with python3Packages; [
>        pre-commit-hooks
>        pdoc3
>        pytest
> -      pytest-cov
> +      pytest-cov-stub

we try not to propagate the stub to downstream users
```suggestion
      pytest-cov
```
