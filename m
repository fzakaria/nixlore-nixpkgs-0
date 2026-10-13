From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildUBoot: skip dts/upstream substitution on U-Boot < 2024.07
Date: Tue, 13 Oct 2026 02:50:54 +0000
Message-ID: <573454.c6137127300@nixpkgs.nixlore.dev>
In-Reply-To: <573454@nixpkgs.nixlore.dev>
References: <573454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573454#issuecomment-6137127300
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 573454 --tests`
Commit: `bfbe1f79cfcef9cbd949467d51cb4904123b9ce6`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- ubootPythonTools.binman

  ✅ 1 test built:

- dumpyara.tests.requiredTools

  ✅ 9 packages built:

- ubootQemuX86
- ubootTools
- ubootQemuX86_64
- android-image-kitchen
- python314Packages.sebaubuntu-libs
- depthcharge-tools
- dumpyara
- python313Packages.sebaubuntu-libs
- diffoscope
