From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chains: init at 1.6.3
Date: Thu, 26 Mar 2026 18:08:35 +0000
Message-ID: <503561.rc2996782450@nixpkgs.nixlore.dev>
In-Reply-To: <503561.rc2996226284@nixpkgs.nixlore.dev>
References: <503561@nixpkgs.nixlore.dev> <503561.rc2996226284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503561#discussion_r2996782450
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chains/package.nix b/pkgs/by-name/ch/chains/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +  luajit,
> +  makeWrapper,
> +  desktopToDarwinBundle,
> +  demoSrc ? false,
> +}:
> +
> +let
> +  stdenv = stdenvNoCC;

No special reason. I was a bit lazy to type `NoCC` everytime.
