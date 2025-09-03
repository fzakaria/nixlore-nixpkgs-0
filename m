From: "me-it-is" <me-it-is@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: fix gpu acceleration
Date: Wed, 03 Sep 2025 18:47:28 +0000
Message-ID: <439068.rc2319882812@nixpkgs.nixlore.dev>
In-Reply-To: <439068.rc2318537693@nixpkgs.nixlore.dev>
References: <439068@nixpkgs.nixlore.dev> <439068.rc2318537693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439068#discussion_r2319882812
X-GitHub-Login: me-it-is
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
> @@ -143,6 +144,15 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    passthru.updateScript = unstableGitUpdater { };
>  
> +  postFixup = ''

I don't think patchelf would work because its being dlopened but I will look at qtWrapperArgs
