From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: fix build with `pkgsLLVM`
Date: Thu, 20 Aug 2026 00:49:06 +0000
Message-ID: <552872.c5349804104@nixpkgs.nixlore.dev>
In-Reply-To: <552872@nixpkgs.nixlore.dev>
References: <552872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552872#issuecomment-5349804104
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How did you figure out that `llvm-config` is coming from `pkgs`? At least looking at the nix file, I don't see how LLVM from `pkgs` is leaking in unless it's coming from `pkgsLLVM.buildPackages.llvm`.
