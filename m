From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: fix gpu acceleration
Date: Wed, 03 Sep 2025 10:29:18 +0000
Message-ID: <439068.rc2318537693@nixpkgs.nixlore.dev>
In-Reply-To: <439068.patch.7abac23c6b3e@nixpkgs.nixlore.dev>
References: <439068@nixpkgs.nixlore.dev> <439068.patch.7abac23c6b3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439068#discussion_r2318537693
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
> @@ -143,6 +144,15 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    passthru.updateScript = unstableGitUpdater { };
>  
> +  postFixup = ''

use `qtWrapperArgs` or try patchelf
