From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: migrate python3Packages with toPythonApplication to by-name
Date: Sat, 01 Nov 2025 08:43:49 +0000
Message-ID: <454559.rc2483232852@nixpkgs.nixlore.dev>
In-Reply-To: <454559.rc2479168948@nixpkgs.nixlore.dev>
References: <454559@nixpkgs.nixlore.dev> <454559.rc2479168948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454559#discussion_r2483232852
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/acquire/package.nix b/pkgs/by-name/ac/acquire/package.nix
> @@ -0,0 +1 @@
> +{ python3Packages }: with python3Packages; toPythonApplication acquire

I'll be honest, I did not try to see whether that fully fixes it. But I will say, that I think this is indeed to complex to migrate to. So if that's what we currently need to solve it, then we shouldn't do it right now :)
