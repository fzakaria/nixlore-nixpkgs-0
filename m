From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin-aliases: cleanups and keep-sorted
Date: Tue, 25 Nov 2025 19:36:09 +0000
Message-ID: <455798.rc2561177241@nixpkgs.nixlore.dev>
In-Reply-To: <455798.patch.3b6b9ffc2d40@nixpkgs.nixlore.dev>
References: <455798@nixpkgs.nixlore.dev> <455798.patch.3b6b9ffc2d40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455798#discussion_r2561177241
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-aliases.nix b/pkgs/top-level/darwin-aliases.nix
> @@ -96,30 +96,18 @@ stubs
> [...]
>    discrete-scroll = pkgs.discrete-scroll; # Added 2024-11-27
>    ditto = throw "'darwin.ditto' has been removed, because it was impure and unused"; # Added 2025-10-18
> -  insert_dylib = throw "'darwin.insert_dylib' has been renamed to 'insert-dylib'"; # Added 2024-04-04
> -  ios-deploy = throw "'darwin.ios-deploy' has been renamed to 'ios-deploy'"; # Added 2024-11-28
> -  iproute2mac = lib.warnOnInstantiate "darwin.iproute2mac has been renamed to iproute2mac" pkgs.iproute2mac; # Added 2024-12-08
> -  libauto = throw "'darwin.libauto' has been removed, as it was broken and unmaintained"; # Added 2024-05-10
>    libresolvHeaders = throw "darwin.libresolvHeaders has been removed; use `lib.getInclude darwin.libresolv`"; # Converted to throw 2025-07-29
> -  libtapi = pkgs.libtapi; # Added 2024-08-16

This was not a throw either, so shouldn't be dropped, yet.
