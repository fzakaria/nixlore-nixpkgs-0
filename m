From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Modular services: no `pkgs`
Date: Sat, 23 Aug 2025 11:16:49 +0000
Message-ID: <435092.rc2295788705@nixpkgs.nixlore.dev>
In-Reply-To: <435092.patch.d88b9464b060@nixpkgs.nixlore.dev>
References: <435092@nixpkgs.nixlore.dev> <435092.patch.d88b9464b060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435092#discussion_r2295788705
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostunnel/package.nix b/pkgs/by-name/gh/ghostunnel/package.nix
> @@ -7,6 +7,8 @@
>    ghostunnel,
>    apple-sdk_12,
>    darwinMinVersionHook,
> +  writeScript,
> +  runtimeShell,
>  }:

Is there a way to avoid having to list out all the dependencies for the service in the package file?

I'm thinking of something similar to `callPackage` when doing the `importApply ./service.nix`?
