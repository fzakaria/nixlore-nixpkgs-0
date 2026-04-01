From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] raxml: Add Darwin and introduce AVX and AVX2 builds
Date: Wed, 01 Apr 2026 11:59:58 +0000
Message-ID: <504364.rc3021633060@nixpkgs.nixlore.dev>
In-Reply-To: <504364.patch.445ba6c6c02c@nixpkgs.nixlore.dev>
References: <504364@nixpkgs.nixlore.dev> <504364.patch.445ba6c6c02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504364#discussion_r3021633060
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raxml/package.nix b/pkgs/by-name/ra/raxml/package.nix

It would be good to use for platforms: `platforms = lib.platform.darwin ++ [ "x86_64-linux" ];` It just helps when the migration away from x86_64-darwin in 26.11.  Ref: #492160
