From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: migrate python3Packages with toPythonApplication to by-name
Date: Sat, 01 Nov 2025 16:49:20 +0000
Message-ID: <454559.rc2483793908@nixpkgs.nixlore.dev>
In-Reply-To: <454559.rc2479168948@nixpkgs.nixlore.dev>
References: <454559@nixpkgs.nixlore.dev> <454559.rc2479168948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454559#discussion_r2483793908
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/acquire/package.nix b/pkgs/by-name/ac/acquire/package.nix
> @@ -0,0 +1 @@
> +{ python3Packages }: with python3Packages; toPythonApplication acquire

> `lib.intersectAttrs (lib.functionArgs override) args`

This suffers from https://github.com/NixOS/nixpkgs/pull/454559#discussion_r2480385902, too, right?
