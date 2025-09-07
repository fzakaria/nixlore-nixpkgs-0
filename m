From: "bpeetz" <bpeetz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: manim-slides: presentation not working
Date: Sun, 07 Sep 2025 16:17:04 +0000
Message-ID: <440756.c3263882690@nixpkgs.nixlore.dev>
In-Reply-To: <440756@nixpkgs.nixlore.dev>
References: <440756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440756#issuecomment-3263882690
X-GitHub-Login: bpeetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As shown in the Pr, both re-compiling `pyqt6` with the override works or simply using the `pyside6` package also works.

Please feel free to test the pr (`NIX_PATH=nixpkgs=./. nix-shell -p '[manim-slides qt6.full (python3.withPackages (ps: [ps.manim-slides ps.manim]))]' --impure` ran in the nixpkgs tree with my pr applied.).
