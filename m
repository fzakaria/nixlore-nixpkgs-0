From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-sat: update, more tests, pull from PyPI for r-ryantm updates
Date: Thu, 16 Oct 2025 08:15:39 +0000
Message-ID: <443368.c3409730275@nixpkgs.nixlore.dev>
In-Reply-To: <443368@nixpkgs.nixlore.dev>
References: <443368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443368#issuecomment-3409730275
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 443368`
Commit: `ce8ade8c8e03ac61c1ac79962523cb75275e54dd`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- portmod
- portmod.dist

  :white_check_mark: 4 packages built:

- python312Packages.python-sat
- python312Packages.python-sat.dist
- python313Packages.python-sat
- python313Packages.python-sat.dist

As @marius851000 mentioned before, the `portmod` build failure is related to `redbaron`, not `python-sat`.
