From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdupes: 1.29.0 -> 1.31.1
Date: Sun, 21 Sep 2025 19:08:52 +0000
Message-ID: <436522.rc2366353036@nixpkgs.nixlore.dev>
In-Reply-To: <436522.patch.6311fd77de1a@nixpkgs.nixlore.dev>
References: <436522@nixpkgs.nixlore.dev> <436522.patch.6311fd77de1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436522#discussion_r2366353036
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jd/jdupes/package.nix b/pkgs/by-name/jd/jdupes/package.nix
> @@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "PREFIX=${placeholder "out"}"
>      # don't link with ../libjodycode
>      "IGNORE_NEARBY_JC=1"
> -    # link with system libjodycode (this case is erroneously missing in v1.29.0)

This should be double-checked.
