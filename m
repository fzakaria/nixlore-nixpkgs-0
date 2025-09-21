From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] android-translation-layer: 0-unstable-2025-08-06 -> 0-unstable-2025-09-14
Date: Sun, 21 Sep 2025 10:43:42 +0000
Message-ID: <442288.c3315911441@nixpkgs.nixlore.dev>
In-Reply-To: <442288@nixpkgs.nixlore.dev>
References: <442288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442288#issuecomment-3315911441
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> art/compiler/utils/arm/assembler_arm_vixl.h:34:10: fatal error: aarch32/macro-assembler-aarch32.h: No such file or directory
> art/compiler/utils/arm64/assembler_arm64.h:37:10: fatal error: aarch64/disasm-aarch64.h: No such file or directory
> ```

In case vixl is required, I packaged it here https://github.com/NixOS/nixpkgs/pull/444925
