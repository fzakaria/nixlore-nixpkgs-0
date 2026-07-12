From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backrest: 1.13.0 -> 1.14.1
Date: Sun, 12 Jul 2026 16:45:29 +0000
Message-ID: <540998.rc3566702986@nixpkgs.nixlore.dev>
In-Reply-To: <540998.rc3566148321@nixpkgs.nixlore.dev>
References: <540998@nixpkgs.nixlore.dev> <540998.rc3566148321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540998#discussion_r3566702986
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/backrest/package.nix b/pkgs/by-name/ba/backrest/package.nix
> @@ -99,6 +99,15 @@ buildGoModule (finalAttrs: {
> [...]
> +  patches = [
> +    # https://github.com/garethgeorge/backrest/pull/1293
> +    ./0001-fix-rm-deprecated-import-github.com-ncruces-go-sqlit.patch
> +    # https://github.com/garethgeorge/backrest/pull/1294
> +    ./0002-fix-exit-after-printing-version.patch
> +    # https://github.com/garethgeorge/backrest/pull/1295
> +    ./0003-fix-quit-tray-on-graceful-shutdown.patch
> +  ];

Seeing the status of PRs open and the time to respond I fear that we will wait a fair bit
