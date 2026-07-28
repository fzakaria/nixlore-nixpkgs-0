From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gladtex: unstable-2023-01-22->4.0
Date: Tue, 28 Jul 2026 09:25:45 +0000
Message-ID: <546510.rc3664353232@nixpkgs.nixlore.dev>
In-Reply-To: <546510.patch.0e536da5e15d@nixpkgs.nixlore.dev>
References: <546510@nixpkgs.nixlore.dev> <546510.patch.0e536da5e15d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546510#discussion_r3664353232
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/gladtex/package.nix b/pkgs/by-name/gl/gladtex/package.nix
> @@ -4,16 +4,16 @@
>    python3Packages,
>  }:
>  
> -python3Packages.buildPythonPackage {
> +python3Packages.buildPythonPackage (finalAttrs: {

Can you switch to using `buildPythonApplication` in this pr also since you're already do `finalAttrs` modernization? (because this is in by-name not under python packages)
