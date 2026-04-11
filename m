From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openblas: backport fix for ARM64 non-SVE DDOT kernel
Date: Sat, 11 Apr 2026 09:49:51 +0000
Message-ID: <508576.c4229218302@nixpkgs.nixlore.dev>
In-Reply-To: <508576@nixpkgs.nixlore.dev>
References: <508576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508576#issuecomment-4229218302
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already had `aarch64-darwin` build in cache, but... I assume it's safer to apply the patch in there as well.
