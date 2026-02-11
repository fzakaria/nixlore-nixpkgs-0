From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pascube: 1.5.1 -> 1.7.0
Date: Wed, 11 Feb 2026 00:05:21 +0000
Message-ID: <481889.rc2790850104@nixpkgs.nixlore.dev>
In-Reply-To: <481889.rc2790646685@nixpkgs.nixlore.dev>
References: <481889@nixpkgs.nixlore.dev> <481889.rc2790646685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481889#discussion_r2790850104
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pascube/package.nix b/pkgs/by-name/pa/pascube/package.nix

I've been basing it off of the [build script](https://github.com/benjamimgois/pascube/blob/1.7.0/pasvulkan/src/lzma_c/build.sh). The [AUR](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=pascube) however only uses x86_64 and has reduced build flags. It might be best to just base it off the AUR and reduce the the platforms that can actually be used.
