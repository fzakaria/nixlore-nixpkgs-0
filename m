From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: adios2: build fails on aarch64-darwin
Date: Sun, 24 Aug 2025 21:06:42 +0000
Message-ID: <436510.c3218377699@nixpkgs.nixlore.dev>
In-Reply-To: <436510@nixpkgs.nixlore.dev>
References: <436510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436510#issuecomment-3218377699
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we also wrap gfortran compiler just as https://github.com/NixOS/nixpkgs/commit/16c4d3969585c74d1f39bfe7f91e33517f22cfc6 does.
There is also a similar issue relating to check_fortran_compiler_flag. https://github.com/NixOS/nixpkgs/issues/27218
