From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nocturne: clean up dependencies for version 1.2.1
Date: Wed, 03 Jun 2026 12:02:45 +0000
Message-ID: <525632.rc3348268543@nixpkgs.nixlore.dev>
In-Reply-To: <525632.rc3326779811@nixpkgs.nixlore.dev>
References: <525632@nixpkgs.nixlore.dev> <525632.rc3326779811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525632#discussion_r3348268543
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nocturne/package.nix b/pkgs/by-name/no/nocturne/package.nix
> @@ -2,80 +2,72 @@
> [...]
> -
>    pythonDependencies = [
>      python3Packages.pygobject3
>      python3Packages.tinytag
>      python3Packages.requests
> +    python3Packages.pillow
>      python3Packages.syncedlyrics
> -    python3Packages.pycairo

less precise ;)
