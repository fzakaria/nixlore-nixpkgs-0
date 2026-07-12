From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backrest: 1.13.0 -> 1.14.1
Date: Sun, 12 Jul 2026 10:47:53 +0000
Message-ID: <540998.rc3566148321@nixpkgs.nixlore.dev>
In-Reply-To: <540998.patch.62a87bee4917@nixpkgs.nixlore.dev>
References: <540998@nixpkgs.nixlore.dev> <540998.patch.62a87bee4917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540998#discussion_r3566148321
X-GitHub-Login: phanirithvij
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

We could wait for 1.14.2 if upstream is responsive, to avoid more nixpkgs pr churn.
