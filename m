From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.etelemetry: fix build
Date: Fri, 20 Mar 2026 17:44:00 +0000
Message-ID: <501673.c4099873940@nixpkgs.nixlore.dev>
In-Reply-To: <501673@nixpkgs.nixlore.dev>
References: <501673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501673#issuecomment-4099873940
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501673`
Commit: `3b498c4ae12b3dc2501c25028f79823f33efea98`

---
### `aarch64-darwin`

  :x: 12 packages failed to build:

- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python313Packages.nipype
- python313Packages.nipype.dist
- python313Packages.niworkflows
- python313Packages.niworkflows.dist
- python314Packages.heudiconv
- python314Packages.heudiconv.dist
- python314Packages.nipype
- python314Packages.nipype.dist
- python314Packages.niworkflows
- python314Packages.niworkflows.dist

  :white_check_mark: 4 packages built:

- python313Packages.etelemetry
- python313Packages.etelemetry.dist
- python314Packages.etelemetry
- python314Packages.etelemetry.dist

---

*Note* build failures are due to unrelated `xvfb` build error.
