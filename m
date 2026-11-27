From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cloup: 3.1.0 -> 4.0.0
Date: Fri, 27 Nov 2026 15:18:45 +0000
Message-ID: <592082.c7221899890@nixpkgs.nixlore.dev>
In-Reply-To: <592082@nixpkgs.nixlore.dev>
References: <592082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592082#issuecomment-7221899890
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`librelane` now builds on all platforms. The remaining aarch64-darwin failures are unrelated to cloup: the runner had to build `ffmpeg-full` from source (no post-staging-next build on Hydra yet), and its `fate-seek-hls` test failed there, which breaks `pyglet` → `moderngl-window` → `manim`, `manim-slides` and `git-sim`. Gaetan's aarch64-darwin run above built `manim` fine.
