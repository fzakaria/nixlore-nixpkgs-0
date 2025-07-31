From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix pkgsLLVM
Date: Thu, 31 Jul 2025 07:22:49 +0000
Message-ID: <429745.rc2244567218@nixpkgs.nixlore.dev>
In-Reply-To: <429745.patch.37c260304c5a@nixpkgs.nixlore.dev>
References: <429745@nixpkgs.nixlore.dev> <429745.patch.37c260304c5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429745#discussion_r2244567218
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix

We don't need to set set the rpath here if we correct https://github.com/NixOS/nixpkgs/pull/320432#discussion_r2244235010.
We can also remove the fake libgcc here since it was already added in #330037.
