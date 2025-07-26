From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] mesa.llvmpipeHook: fix GLX, add GBM, add comments
Date: Sat, 26 Jul 2025 11:57:51 +0000
Message-ID: <428569.c3121692468@nixpkgs.nixlore.dev>
In-Reply-To: <428569@nixpkgs.nixlore.dev>
References: <428569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428569#issuecomment-3121692468
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact, python3Packages.pyopencl are doing check with pocl backend.
https://github.com/NixOS/nixpkgs/blob/7fd36ee82c0275fb545775cc5e4d30542899511d/pkgs/by-name/po/pocl/setup-hook.sh#L1-L6
python3Packages.loopy may also want a portable opencl backend doing check. See https://github.com/NixOS/nixpkgs/blob/7fd36ee82c0275fb545775cc5e4d30542899511d/pkgs/development/python-modules/loopy/default.nix#L76-L77 
These packages' test should also work with mesa's llvmpipe backend. 
I am seeking a new setuphook setting opencl backend for doing opencl related check, any suggestion.
