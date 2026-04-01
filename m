From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] raxml: Add Darwin and introduce AVX and AVX2 builds
Date: Wed, 01 Apr 2026 12:13:08 +0000
Message-ID: <504364.rc3021695385@nixpkgs.nixlore.dev>
In-Reply-To: <504364.rc3021633060@nixpkgs.nixlore.dev>
References: <504364@nixpkgs.nixlore.dev> <504364.rc3021633060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504364#discussion_r3021695385
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raxml/package.nix b/pkgs/by-name/ra/raxml/package.nix

I'm not sure if the codebase is compatible with aarch64. That is the main reason why it has been limited to `x86_64`.
I understand that including `lib.platform.darwin` would also add that target.
