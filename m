From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] commet-chat: init at 0.4.2+hotfix.2
Date: Wed, 04 Mar 2026 13:17:00 +0000
Message-ID: <491888.rc2883743020@nixpkgs.nixlore.dev>
In-Reply-To: <491888.patch.697246d75721@nixpkgs.nixlore.dev>
References: <491888@nixpkgs.nixlore.dev> <491888.patch.697246d75721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491888#discussion_r2883743020
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commet-chat/package.nix b/pkgs/by-name/co/commet-chat/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +
> +  flutterBuildFlags = [
> +    "--release"
> +    "--dart-define=BUILD_MODE=release"
> +    "--dart-define=PLATFORM=linux"
> +    "--dart-define=VERSION_TAG=v${version}"
> +    "--dart-define=GIT_HASH=${rev}"
> +    "--dart-define=BUILD_DETAIL=linux-x64"

What if it's arm64?
