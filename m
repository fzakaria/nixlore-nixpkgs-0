From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove nixfmt from update scripts' shebangs
Date: Fri, 15 Aug 2025 19:45:12 +0000
Message-ID: <433588.rc2279763063@nixpkgs.nixlore.dev>
In-Reply-To: <433588.rc2276602604@nixpkgs.nixlore.dev>
References: <433588@nixpkgs.nixlore.dev> <433588.rc2276602604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433588#discussion_r2279763063
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -I nixpkgs=./. -i bash -p curl jq nix gnused nixfmt
> +#!nix-shell -I nixpkgs=./. -i bash -p curl jq nix gnused

> This will break dotnet updates because this is called from a pure shell.

Would an alternative be to remove `--pure` from the other shell?
