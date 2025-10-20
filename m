From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: 1.5.0 -> 1.5.2
Date: Mon, 20 Oct 2025 15:19:57 +0000
Message-ID: <453767.c3422552634@nixpkgs.nixlore.dev>
In-Reply-To: <453767@nixpkgs.nixlore.dev>
References: <453767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453767#issuecomment-3422552634
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453767`
Commit: [`e76e2ea51d4b40a9fbafacfc79f1444ecee0d940`](https://github.com/NixOS/nixpkgs/commit/e76e2ea51d4b40a9fbafacfc79f1444ecee0d940) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e76e2ea51d4b40a9fbafacfc79f1444ecee0d940..pull/453767/head))
Merge: [`eaf9c749ac43babddcc997c36dfc5a82be991515`](https://github.com/NixOS/nixpkgs/commit/eaf9c749ac43babddcc997c36dfc5a82be991515)

Logs: https://github.com/normalcea/nixpkgs-review-gha/actions/runs/18656444885

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- m1n1

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- m1n1

---

Error logs: `aarch64-darwin`

m1n1
<pre>Shell options:
	-ilrsD or -c command or -O shopt_option		(invocation only)
	-abefhkmnptuvxBCEHPT or -o option
/nix/store/xhsnsmvh1ka5mxszd1psxq36vaanb8jy-bash-5.3p3/bin/bash: line 1: /bin/clang: No such file or directory
  IMG   build/bootlogo_48.bin
  IMG   build/bootlogo_128.bin
  CFG   build/build_cfg.h
  IMG   build/bootlogo_256.bin
  TAG   build/build_tag.h
  AS    build/chainload_asm.o
  CC    build/chickens.o
  CC    build/chickens_avalanche.o
/nix/store/xhsnsmvh1ka5mxszd1psxq36vaanb8jy-bash-5.3p3/bin/bash: line 1: /bin/clang: No such file or directory
make: *** [Makefile:208: build/chainload_asm.o] Error 127
make: *** Waiting for unfinished jobs....
/nix/store/xhsnsmvh1ka5mxszd1psxq36vaanb8jy-bash-5.3p3/bin/bash: line 1: /bin/clang: No such file or directory
make: *** [Makefile:220: build/chickens.o] Error 127
/nix/store/xhsnsmvh1ka5mxszd1psxq36vaanb8jy-bash-5.3p3/bin/bash: line 1: /bin/clang: No such file or directory
make: *** [Makefile:220: build/chickens_avalanche.o] Error 127
rm build/bootlogo_48.bin build/bootlogo_256.bin build/bootlogo_128.bin</pre>
