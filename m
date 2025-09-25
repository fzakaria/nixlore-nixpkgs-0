From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Thu, 25 Sep 2025 11:40:07 +0000
Message-ID: <444470.rc2378800827@nixpkgs.nixlore.dev>
In-Reply-To: <444470.patch.1acd8658f091@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.patch.1acd8658f091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2378800827
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/cygwin/default.nix b/pkgs/os-specific/cygwin/default.nix
> @@ -17,6 +17,9 @@ makeScopeWithSplicing' {
>        w32api = callPackage ./w32api { };
>        w32api-headers = callPackage ./w32api/headers.nix { };
>  
> +      newlib-cygwin = callPackage ./newlib-cygwin { };
> +      # this is here to avoid symlinks being made to cygwin1.dll in /nix/store

I'm not sure I get this.  Can you explain in more detail?
