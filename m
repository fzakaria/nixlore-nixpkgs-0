From: "daveseddon-runpod" <daveseddon-runpod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valhalla: fix missing libsodium in RUNPATH
Date: Wed, 25 Nov 2026 05:54:17 +0000
Message-ID: <589535.r6052529961@nixpkgs.nixlore.dev>
In-Reply-To: <589535@nixpkgs.nixlore.dev>
References: <589535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589535#pullrequestreview-6052529961
X-GitHub-Login: daveseddon-runpod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified on x86_64-linux: the fix resolves the missing libsodium error, all 21 ELF executables load, and both package tests pass.

Could you drop the code comment above `libsodium`? The input matches prime-server's, so the comment isn't needed.
