From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xtool: init at 1.24.0
Date: Tue, 10 Nov 2026 14:01:08 +0000
Message-ID: <548520.rc4525753592@nixpkgs.nixlore.dev>
In-Reply-To: <548520.rc4525684477@nixpkgs.nixlore.dev>
References: <548520@nixpkgs.nixlore.dev> <548520.rc4525684477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548520#discussion_r4525753592
X-GitHub-Login: DimitarNestorov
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

Also do you know if everything works fine if Swift is updated but Xcode is behind?

FYI https://xcodereleases.com also tracks which Swift version is shipped with Xcode and has a JSON API
