From: "gefla" <gefla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] av1an-unwrapped: 0.4.4 -> 0.5.2
Date: Sun, 17 May 2026 15:08:04 +0000
Message-ID: <521196.r4305628728@nixpkgs.nixlore.dev>
In-Reply-To: <521196@nixpkgs.nixlore.dev>
References: <521196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521196#pullrequestreview-4305628728
X-GitHub-Login: gefla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 521196`
Commit: `c31e6db56c9300a6d0c447f4af85cfc0addf72de`

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- av1an
- av1an-unwrapped
```
[nix-shell:~/.cache/nixpkgs-review/pr-521196]$ ./results/av1an-aarch64-darwin/bin/av1an --version
av1an 0.5.2-unstable (rev VERGEN_IDEMPOTENT_OUTPUT) (Release)

* Compiler
  rustc 1.94.1 (LLVM 21.1)

* Target Triple
  aarch64-apple-darwin

* Date Info
  Commit Date:  VERGEN_IDEMPOTENT_OUTPUT

* VapourSynth Plugins
  systems.innocent.lsmas : Not found
  com.vapoursynth.ffms2  : Not found
  com.vapoursynth.dgdecodenv : Not found
  com.vapoursynth.bestsource : Not found
  com.julek.plugin : Not found
  com.julek.vszip : Not found
  com.lumen.vship : Not found

* Available Encoders
  aomenc  : AOMedia Project AV1 Encoder 3.12.1
  SVT-AV1 : Not found
  rav1e   : Not found
  x264    : x264 0.164.x
  x265    : HEVC encoder version 4.1+1-1d117be
  vpxenc  : WebM Project VP9 Encoder v1.16.0
```

Reviewed-by: gefla <gefla@users.noreply.github.com>
