From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc-unwrapped: Fix build on powerpc64-linux
Date: Wed, 04 Nov 2026 14:07:09 +0000
Message-ID: <579230.rc4468528254@nixpkgs.nixlore.dev>
In-Reply-To: <579230.rc4378058907@nixpkgs.nixlore.dev>
References: <579230@nixpkgs.nixlore.dev> <579230.rc4378058907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579230#discussion_r4468528254
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/1_99.nix b/pkgs/development/compilers/rust/1_99.nix

i'd honestly prefer just vendoring the patch with your modifications; we find it way more comprehensible to read that way.
