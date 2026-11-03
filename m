From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: elaborate the bare-metal Rust target platform
Date: Tue, 03 Nov 2026 21:54:01 +0000
Message-ID: <582820.c6616357793@nixpkgs.nixlore.dev>
In-Reply-To: <582820@nixpkgs.nixlore.dev>
References: <582820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582820#issuecomment-6616357793
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For this sort of package the way that stdenv is meant to be used, you would write something like `pkgsCross.aarch64-embedded.m1n1` rather than assembling your own stdenv inside a package. But I'm not a cop.
