From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devShell interface
Date: Mon, 20 Jul 2026 16:46:49 +0000
Message-ID: <509697.rc3615962931@nixpkgs.nixlore.dev>
In-Reply-To: <509697.patch.8cc707845c86@nixpkgs.nixlore.dev>
References: <509697@nixpkgs.nixlore.dev> <509697.patch.8cc707845c86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509697#discussion_r3615962931
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -1727,6 +1727,22 @@ This may cause problems with code that does advanced stack manipulation, and deb
>  
>  Pre-ARM v8.3 processors will ignore Pointer Authentication instructions, so code built with this flag will continue to work on older processors, though without any of the intended protections. If enabling this flag, it is recommended to ensure the resultant packages are tested against an ARM v8.3+ linux system with known-working Pointer Authentication support so that any breakage caused by this feature is actually detected.
>  
> +## Development Shells {#sec-devshells}
> +
> +Any package built with `stdenv` will have a `.devShell` attribute. This is a special attribute used by `nix develop` to enter a development shell for a package. However, you do not need `nix develop` to use a stdenv-produced development shell. It is also possible to `nix run` a package's `.devShell`, or manually run the `bin/setup` program in its default output.

```suggestion
Any package built with `stdenv` will have a `.devShell` attribute. This is a special attribute used by `nix develop` to enter a development shell for a package. However, you do not need `nix develop` to use a stdenv-produced development shell. It is also possible to `nix run` a package's `.devShell`, or manually run the `bin/run-shell` program in its default output.
```
