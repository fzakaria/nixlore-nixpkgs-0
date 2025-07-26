From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: whisperx: ctranslate2 is not compiled with cuda support
Date: Sat, 26 Jul 2025 11:43:04 +0000
Message-ID: <428499.c3121675790@nixpkgs.nixlore.dev>
In-Reply-To: <428499@nixpkgs.nixlore.dev>
References: <428499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428499#issuecomment-3121675790
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `ctranslate2` package respects the `cudaSupport` flag to build with support for CUDA.


See https://wiki.nixos.org/wiki/CUDA for how to get started with CUDA.
