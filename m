From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fish: 4.1.2 -> 4.2.0
Date: Mon, 10 Nov 2025 16:54:40 +0000
Message-ID: <460330.rc2511293440@nixpkgs.nixlore.dev>
In-Reply-To: <460330.patch.454d683fcaa7@nixpkgs.nixlore.dev>
References: <460330@nixpkgs.nixlore.dev> <460330.patch.454d683fcaa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460330#discussion_r2511293440
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
> @@ -386,6 +383,7 @@ stdenv.mkDerivation (finalAttrs: {
>        winter
>        sigmasquadron
>        rvdp
> +      lonerOrz

I'm not sure if we really need another maintainer, but this should be a separate commit.
