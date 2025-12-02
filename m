From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin-aliases: cleanups and keep-sorted
Date: Tue, 02 Dec 2025 10:59:12 +0000
Message-ID: <455798.rc2580677710@nixpkgs.nixlore.dev>
In-Reply-To: <455798.rc2561176626@nixpkgs.nixlore.dev>
References: <455798@nixpkgs.nixlore.dev> <455798.rc2561176626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455798#discussion_r2580677710
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-aliases.nix b/pkgs/top-level/darwin-aliases.nix
> @@ -96,30 +96,18 @@ stubs
> [...]
>    cctools-apple = pkgs.cctools; # Added 2024-07-01
>    cctools-llvm = pkgs.cctools; # Added 2024-07-01
>    cctools-port = pkgs.cctools; # Added 2024-07-17
>    discrete-scroll = pkgs.discrete-scroll; # Added 2024-11-27
>    ditto = throw "'darwin.ditto' has been removed, because it was impure and unused"; # Added 2025-10-18
> -  insert_dylib = throw "'darwin.insert_dylib' has been renamed to 'insert-dylib'"; # Added 2024-04-04
> -  ios-deploy = throw "'darwin.ios-deploy' has been renamed to 'ios-deploy'"; # Added 2024-11-28
> -  iproute2mac = lib.warnOnInstantiate "darwin.iproute2mac has been renamed to iproute2mac" pkgs.iproute2mac; # Added 2024-12-08

> I thougth we are dropping all aliases before 2025.6 based on discussions in other prs but ok

Have a look at https://github.com/NixOS/nixpkgs/pull/456065/commits, which you are likely referring to: It drops old *throws* and turns old other aliases *into throws*.
