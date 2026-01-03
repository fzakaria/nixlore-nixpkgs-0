From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] ffmpeg: enable MinGW cross-compilation
Date: Sat, 03 Jan 2026 21:39:45 +0000
Message-ID: <476638.c3707377501@nixpkgs.nixlore.dev>
In-Reply-To: <476638@nixpkgs.nixlore.dev>
References: <476638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476638#issuecomment-3707377501
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh golly, I was wondering why I got a CI review request on a supposed change to just ffmpeg…

Please resolve the formatting issues that CI indicated (`nix-shell --run treefmt` in repo root), and split this into per-package PRs.

And when those PRs cause mass-rebuilds, target them at the staging branch instead of master. This is [in one of the files](https://github.com/NixOS/nixpkgs/blob/85d1ff830d824ffccb54c60eecb27672b26c8b63/CONTRIBUTING.md#changes-causing-mass-rebuilds) you marked as having read & deemed fulfilled in the OP, so please revisit that.
