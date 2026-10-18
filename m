From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: add syclSupport; llama-cpp-sycl: init at 0.6.0
Date: Sun, 18 Oct 2026 01:11:07 +0000
Message-ID: <575183.c6244081967@nixpkgs.nixlore.dev>
In-Reply-To: <575183@nixpkgs.nixlore.dev>
References: <575183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575183#issuecomment-6244081967
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 12 failures come from current master, not from this PR.

- handbrake's ffmpeg patches do not apply to ffmpeg 8.1.3. tdarr, tdarr-node and tdarr-server fail through handbrake.
- manim 0.22.0 fails `test_manim_init_subcommand`. manim-slides and git-sim fail through it.
- pygame 2.6.1 fails to compile with Cython 3.3.0, and bsuite 0.3.6 fails to apply its patch. python313Packages.pytmx and both vmas fail through those.

Hydra last built these packages before those updates.
