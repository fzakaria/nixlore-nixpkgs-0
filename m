From: "Trivaris" <Trivaris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sun, 08 Feb 2026 08:41:59 +0000
Message-ID: <487045.rc2778908413@nixpkgs.nixlore.dev>
In-Reply-To: <487045.rc2778858188@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev> <487045.rc2778858188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#discussion_r2778908413
X-GitHub-Login: Trivaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millennium/millennium-64.nix b/pkgs/by-name/mi/millennium/millennium-64.nix

Yes, it compiles, however because of the `meta.platforms` attribute, the build process will throw an unsupported architecture error, as `pkgsi686Linux.stdenv.mkDerivation` is used in that case
Or is there another way to get it to work? Using the normal `stdenv.mkDerivation`, the build will fail.
