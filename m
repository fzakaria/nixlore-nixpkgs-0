From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhtbsign: init at 0-unstable-2022-11-10
Date: Wed, 08 Oct 2025 16:22:35 +0000
Message-ID: <449597.c3382320814@nixpkgs.nixlore.dev>
In-Reply-To: <449597@nixpkgs.nixlore.dev>
References: <449597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449597#issuecomment-3382320814
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)
> 
> Command: `nixpkgs-review pr 449597` Commit: [`9455379a836e91a822f1439cb8cd4b461d7385b9`](https://github.com/NixOS/nixpkgs/commit/9455379a836e91a822f1439cb8cd4b461d7385b9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9455379a836e91a822f1439cb8cd4b461d7385b9..pull/449597/head)) Merge: [`d21c46762206bb0470126a89e3bc2ba93fdfa39d`](https://github.com/NixOS/nixpkgs/commit/d21c46762206bb0470126a89e3bc2ba93fdfa39d)
> 
> Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18323137364
> ### `x86_64-linux`
> ✅ 1 package built:
> 
> 
> ### `aarch64-linux`
> ✅ 1 package built:
> 
> 
> ### `x86_64-darwin` (sandbox = true)
> ❌ 1 package failed to build:
> 
> 
> Error logs: `x86_64-darwin`
> 
> ### `aarch64-darwin` (sandbox = true)
> ❌ 1 package failed to build:
> 
> 
> Error logs: `aarch64-darwin`
> dhtbsign
> 
> Running phase: unpackPhase
> @nix { "action": "setPhase", "phase": "unpackPhase" }
> unpacking source archive /nix/store/6w704p2z8ih2gzfhs1dl65jvikcxbk1v-source
> source root is source
> Running phase: patchPhase
> @nix { "action": "setPhase", "phase": "patchPhase" }
> Running phase: updateAutotoolsGnuConfigScriptsPhase
> @nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
> Running phase: configurePhase
> @nix { "action": "setPhase", "phase": "configurePhase" }
> no configure script, doing nothing
> Running phase: buildPhase
> @nix { "action": "setPhase", "phase": "buildPhase" }
> build flags: SHELL=/nix/store/xhsnsmvh1ka5mxszd1psxq36vaanb8jy-bash-5.3p3/bin/bash
> clang -o dhtbsign.o -ffunction-sections -O3 -c dhtbsign.c -I. -Werror
> error: unknown warning option '-Werror=stringop-overflow'; did you mean '-Werror=shift-overflow'? [-Werror,-Wunknown-warning-option]
> make: *** [Makefile:42: dhtbsign.o] Error 1

Thanks, should be fixed now.
