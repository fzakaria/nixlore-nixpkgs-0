From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-plugin-update: disable updateScript passthru
Date: Thu, 12 Mar 2026 14:10:00 +0000
Message-ID: <499041.rc2924930585@nixpkgs.nixlore.dev>
In-Reply-To: <499041.patch.3d3db7c878f0@nixpkgs.nixlore.dev>
References: <499041@nixpkgs.nixlore.dev> <499041.patch.3d3db7c878f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499041#discussion_r2924930585
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/default.nix b/pkgs/development/python-modules/nixpkgs-plugin-update/default.nix
> @@ -32,6 +32,9 @@ buildPythonPackage {
>      mypy
>    '';
>  
> +  # NOTE: Causes crash with maintainer scripts

I would put the error `# NOTE: causes `Could not find a url in the derivations src attribute` with maintainer scripts`.

I am not very familiar with the updaterScript but it seems legitimate.
