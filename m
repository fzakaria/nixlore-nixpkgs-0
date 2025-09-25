From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Thu, 25 Sep 2025 11:27:29 +0000
Message-ID: <444470.rc2378771353@nixpkgs.nixlore.dev>
In-Reply-To: <444470.patch.39fd8e4adfcd@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.patch.39fd8e4adfcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2378771353
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -337,8 +337,7 @@ rec {
>        kernel = kernels.windows;
>      };
>      isCygwin = {
> -      kernel = kernels.windows;
> -      abi = abis.cygnus;
> +      kernel = kernels.cygwin;

Given we evidently already had some Cygwin support, can the commit message please explain why what we had before was wrong?
