From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] idris2: Move to by-name, clean-up, add `withPackages` helper, make unwrapped compiler
Date: Tue, 21 Oct 2025 15:51:16 +0000
Message-ID: <445120.rc2448846126@nixpkgs.nixlore.dev>
In-Reply-To: <445120.patch.429035971208@nixpkgs.nixlore.dev>
References: <445120@nixpkgs.nixlore.dev> <445120.patch.429035971208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445120#discussion_r2448846126
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/idris2/build-idris.nix b/pkgs/development/compilers/idris2/build-idris.nix

I think this is a bit odd to find in the wrapper for every binary built with the idris2 compiler given it is only relevant for the small subset of binaries that build Idris2 projects (pretty much just the main Idris2 compiler and any forks of it).
