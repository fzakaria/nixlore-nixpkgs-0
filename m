From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xtool: init at 1.24.0
Date: Tue, 10 Nov 2026 13:54:38 +0000
Message-ID: <548520.rc4525684477@nixpkgs.nixlore.dev>
In-Reply-To: <548520.patch.d9eb8be2f1b3@nixpkgs.nixlore.dev>
References: <548520@nixpkgs.nixlore.dev> <548520.patch.d9eb8be2f1b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548520#discussion_r4525684477
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xt/xtool/sdk.nix b/pkgs/by-name/xt/xtool/sdk.nix
> @@ -0,0 +1,45 @@
> [...]
> +  lib,
> +  runCommand,
> +  darwin,
> +  jq,
> +  swift,
> +  xtool,
> +  # keep in sync with the Swift version in Nixpkgs
> +  xcode ? darwin.xcode_27_1,

While the version of Swift on master is 6.4.0, the version on staging is 6.4.2 (which is with Xcode 27.2 according to the [release announcement][1]). Once this is merged, will a separate PR be needed to bump the Xcode version on staging to match the version of Swift in Nixpkgs?

[1]: https://forums.swift.org/t/announcing-swift-6-4-2/90337
