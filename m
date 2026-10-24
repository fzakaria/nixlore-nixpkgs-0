From: "blokyk" <blokyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fluffychat: 2.9.4 -> 2.11.1
Date: Sat, 24 Oct 2026 10:07:00 +0000
Message-ID: <575985.rc4366801922@nixpkgs.nixlore.dev>
In-Reply-To: <575985.rc4366726973@nixpkgs.nixlore.dev>
References: <575985@nixpkgs.nixlore.dev> <575985.rc4366726973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575985#discussion_r4366801922
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/package-source-builders/media_kit/default.nix b/pkgs/development/compilers/dart/package-source-builders/media_kit/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  inherit (src) passthru;
> +
> +  dontBuild = true;
> +
> +  postPatch = ''
> +    # in git pubs, we're at the root of the repo, so we need to move into media_kit/
> +    # but in pub.dev-fetched ones, media_kit/ is already the root, so don't move
> +    pushd media_kit || true

didn't know about this, thanks a lot!
