From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krew: adopt modern best practices
Date: Sun, 15 Mar 2026 08:55:29 +0000
Message-ID: <480951.rc2936469384@nixpkgs.nixlore.dev>
In-Reply-To: <480951.patch.a6e25bb7b834@nixpkgs.nixlore.dev>
References: <480951@nixpkgs.nixlore.dev> <480951.patch.a6e25bb7b834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480951#discussion_r2936469384
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krew/package.nix b/pkgs/by-name/kr/krew/package.nix
> @@ -4,17 +4,18 @@
>    fetchFromGitHub,
>    makeWrapper,
>    gitMinimal,
> +  nix-update-script,
>  }:
>  
> -buildGoModule rec {
> +buildGoModule (finalAttrs: {

It appears this change was already applied in https://github.com/NixOS/nixpkgs/commit/9380e05c3c67f650676c36bbfb7581c52671878b
