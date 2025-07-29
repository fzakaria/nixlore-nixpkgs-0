From: "chrisheib" <chrisheib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: orca-slicer: can't install due to dependency on insecure package
Date: Tue, 29 Jul 2025 18:46:15 +0000
Message-ID: <429433.c3133653628@nixpkgs.nixlore.dev>
In-Reply-To: <429433@nixpkgs.nixlore.dev>
References: <429433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429433#issuecomment-3133653628
X-GitHub-Login: chrisheib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There have been discussions in #415703 about prusa-slicer that might also apply here. According to https://github.com/NixOS/nixpkgs/issues/360897#issuecomment-2798854783 maybe there just needs to be a cherrypick of https://github.com/prusa3d/PrusaSlicer/commit/a552b8fd07a2c16b854db6dd0611cc1ee38d32ff and related to enable webkit 4.1, which should probably fix the old libsoup dependency.
