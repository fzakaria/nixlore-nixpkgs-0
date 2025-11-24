From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_vicinae:_0.16.8_=E2=86=92_0.16.10,_fix_build_wi?= =?utf-8?q?th_strictDeps?=
Date: Mon, 24 Nov 2025 04:16:18 +0000
Message-ID: <464457.rc2554605163@nixpkgs.nixlore.dev>
In-Reply-To: <464457.patch.baa38f15a7fb@nixpkgs.nixlore.dev>
References: <464457@nixpkgs.nixlore.dev> <464457.patch.baa38f15a7fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464457#discussion_r2554605163
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
> @@ -59,8 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    buildInputs = [
> +    abseil-cpp
>      cmark-gfm
> -    grpc-tools

Ask author.
