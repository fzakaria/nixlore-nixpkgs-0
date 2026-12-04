From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib.systems: add ARM64EC MinGW and i686 LLVM MinGW
Date: Fri, 04 Dec 2026 21:05:51 +0000
Message-ID: <597544.rc4805958422@nixpkgs.nixlore.dev>
In-Reply-To: <597544.rc4803681683@nixpkgs.nixlore.dev>
References: <597544@nixpkgs.nixlore.dev> <597544.rc4803681683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597544#discussion_r4805958422
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix

Only ARM64EC was broken. I don’t know if it’s an LLVM bug or a quirk of the way we put together our LLVM builds, but this fixes it.
