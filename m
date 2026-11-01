From: "iamppborah" <iamppborah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] herdr-core, herdr-desktop: init
Date: Sun, 01 Nov 2026 11:14:45 +0000
Message-ID: <581031.c6557184569@nixpkgs.nixlore.dev>
In-Reply-To: <581031@nixpkgs.nixlore.dev>
References: <581031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581031#issuecomment-6557184569
X-GitHub-Login: iamppborah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tophcodes I sent the Darwin changes as tophcodes/nixpkgs#1, into `init-herdr`. It has your 4d7cc4a plus:

- the `compiler_rt` fix: `bundle_compiler_rt = false` now applies only on Linux, since Ghostty's `libsystem_override.sh` needs `compiler_rt.o` on Darwin
- the gpui Touch Bar patch dropped: the build doesn't need it and zed-industries/zed#65186 is still unmerged
- me added as a maintainer of both packages

`nixpkgs-review` of that branch on aarch64-darwin: herdr-core and herdr-desktop both build.
Once it's in this PR, I'll post a proper `nixpkgs-review pr 581031` result for aarch64-darwin here.
