From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocl: 7.0 -> 7.0-unstable-2025-09-30
Date: Sun, 05 Oct 2025 16:02:01 +0000
Message-ID: <448511.c3369150754@nixpkgs.nixlore.dev>
In-Reply-To: <448511@nixpkgs.nixlore.dev>
References: <448511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448511#issuecomment-3369150754
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I'd prefer switching the llvmPackages input to default to LLVM 20

My first attempt was trying to replace llvmPackages with llvmPackages_20, pocl build fine. However downsteam pyopencl segfault when doing check with pocl.
