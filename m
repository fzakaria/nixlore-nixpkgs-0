From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradient-frontend: init at 2.0.1
Date: Wed, 11 Nov 2026 22:28:20 +0000
Message-ID: <579641.rc4543900995@nixpkgs.nixlore.dev>
In-Reply-To: <579641.patch.c61851ca7326@nixpkgs.nixlore.dev>
References: <579641@nixpkgs.nixlore.dev> <579641.patch.c61851ca7326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579641#discussion_r4543900995
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gradient-frontend/package.nix b/pkgs/by-name/gr/gradient-frontend/package.nix
> @@ -16,13 +16,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        pname
>        version
>        src
>        sourceRoot
> +      patches
>        ;
>  
>      fetcherVersion = 4;

sigh, pnpm is annoying. Maybe fetcher 5 fixes some more things? I am kinda out of ideas, maybe we just mark it linux only
