From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Build Failures with CMake 4
Date: Fri, 24 Oct 2025 02:09:41 +0000
Message-ID: <445447.c3440456487@nixpkgs.nixlore.dev>
In-Reply-To: <445447@nixpkgs.nixlore.dev>
References: <445447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3440456487
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `libsForQt5.kdb` package is listed here but was already failing on `x86_64-linux` before the change to CMake 4; that is, `nix-build -A libsForQt5.kdb` fails for me on commit d7f52a7a640bc54c7bb414cca603835bf8dd4b10.
