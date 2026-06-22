From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maxima: 5.47.0 -> 5.49.0
Date: Mon, 22 Jun 2026 15:23:48 +0000
Message-ID: <533427.rc3453434635@nixpkgs.nixlore.dev>
In-Reply-To: <533427.patch.8ad04fb4ff34@nixpkgs.nixlore.dev>
References: <533427@nixpkgs.nixlore.dev> <533427.patch.8ad04fb4ff34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533427#discussion_r3453434635
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maxima/package.nix b/pkgs/by-name/ma/maxima/package.nix
> @@ -85,8 +85,6 @@ stdenv.mkDerivation (finalAttrs: {
>        url = "https://raw.githubusercontent.com/sagemath/sage/07d6c37d18811e2b377a9689790a7c5e24da16ba/build/pkgs/maxima/patches/undoing_true_false_printing_patch.patch";
>        sha256 = "0fvi3rcjv6743sqsbgdzazy9jb6r1p1yq63zyj9fx42wd1hgf7yx";
>      })
> -
> -    ./5.47.0-CVE-2024-34490.patch

Please `git rm` this file.
