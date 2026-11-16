From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xtool: init at 1.24.0
Date: Mon, 16 Nov 2026 05:39:54 +0000
Message-ID: <548520.rc4582332657@nixpkgs.nixlore.dev>
In-Reply-To: <548520.rc4525684477@nixpkgs.nixlore.dev>
References: <548520@nixpkgs.nixlore.dev> <548520.rc4525684477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548520#discussion_r4582332657
X-GitHub-Login: ap-1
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

Yes, it should be updated to 27.2 after 6.4.2. Upstream uses 6.4.1 with 27.1 (6.4.0), so using newer swift with an older xcode version should be fine.
