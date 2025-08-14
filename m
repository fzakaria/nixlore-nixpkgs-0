From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet: august 2025 releases
Date: Thu, 14 Aug 2025 07:57:37 +0000
Message-ID: <431468.rc2275796878@nixpkgs.nixlore.dev>
In-Reply-To: <431468.patch.51dddde44869@nixpkgs.nixlore.dev>
References: <431468@nixpkgs.nixlore.dev> <431468.patch.51dddde44869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431468#discussion_r2275796878
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -I nixpkgs=./. -i bash -p curl jq nix gnused
> +#!nix-shell -I nixpkgs=./. -i bash -p curl jq nix gnused nixfmt

`nixfmt` was removed on purpose from update scripts' shebangs in https://github.com/NixOS/nixpkgs/commit/b68cc636d3d150925699486e3122a1d8da4e4984. This is expected to be available via nixpkgs' nix-shell environment / treefmt configuration instead.

Removed again in #433588.
