From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video2midi: drop
Date: Thu, 01 Jan 2026 12:55:13 +0000
Message-ID: <475872.c3703664498@nixpkgs.nixlore.dev>
In-Reply-To: <475872@nixpkgs.nixlore.dev>
References: <475872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475872#issuecomment-3703664498
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at:
- https://github.com/NixOS/nixpkgs/pull/356869
```
nix-build -A video2midi https://github.com/r-ryantm/nixpkgs/archive/ee355521d0d0ae2cdc7ae33cd193a3538274f3a9.tar.gz
```
```
<frozen importlib._bootstrap>:488: RuntimeWarning: Your system is avx2 capable but pygame was not built with support for it. The performance of some of your blits could be adversely affected. Consider enabling compile time detection with environment variables like PYGAME_DETECT_AVX2=1 if you are compiling without cross compilation.
pygame 2.6.0 (SDL 2.30.6, Python 3.12.7)
Hello from the pygame community. https://www.pygame.org/contribute.html
open file [/home/sigmanificient/Downloads/rick.mp4]
Traceback (most recent call last):
  File "/nix/store/p3x3agdw2xq1k25q89yysdrh6vy0cqyh-video2midi-0.4.9/bin/.v2m.py-wrapped", line 74, in <module>
    import video2midi.settings as settings
ModuleNotFoundError: No module named 'video2midi'
```
