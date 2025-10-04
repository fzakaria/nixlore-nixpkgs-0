From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.nocasedict: fetch src from GitHub
Date: Sat, 04 Oct 2025 16:39:40 +0000
Message-ID: <444922.c3368401535@nixpkgs.nixlore.dev>
In-Reply-To: <444922@nixpkgs.nixlore.dev>
References: <444922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444922#issuecomment-3368401535
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the PR to exclude the changes that were already made in https://github.com/NixOS/nixpkgs/commit/804305fc1f20028839106f249ece8fc3d3894a33.

cc @fabaff because you authored the above commit

## `nixpkgs-review` result for [#444922](https://github.com/NixOS/nixpkgs/pull/444922)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444922`
Commit: [`1db73de007439bb9b8d49c292d5380ad4919fff9`](https://github.com/NixOS/nixpkgs/commit/1db73de007439bb9b8d49c292d5380ad4919fff9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1db73de007439bb9b8d49c292d5380ad4919fff9..pull/444922/head))
Merge: [`d80a7afef41199d4e54e6aa29524c9835f4983d8`](https://github.com/NixOS/nixpkgs/commit/d80a7afef41199d4e54e6aa29524c9835f4983d8)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/18246474761

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- nagiosPlugins.check_esxi_hardware
- python312Packages.pywbem
- python312Packages.pywbem.dist
- python313Packages.pywbem
- python313Packages.pywbem.dist

  :white_check_mark: 4 packages built:

- python312Packages.nocasedict
- python312Packages.nocasedict.dist
- python313Packages.nocasedict
- python313Packages.nocasedict.dist

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- nagiosPlugins.check_esxi_hardware
- python312Packages.pywbem
- python312Packages.pywbem.dist
- python313Packages.pywbem
- python313Packages.pywbem.dist

  :white_check_mark: 4 packages built:

- python312Packages.nocasedict
- python312Packages.nocasedict.dist
- python313Packages.nocasedict
- python313Packages.nocasedict.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- nagiosPlugins.check_esxi_hardware
- python312Packages.pywbem
- python312Packages.pywbem.dist
- python313Packages.pywbem
- python313Packages.pywbem.dist

  :white_check_mark: 4 packages built:

- python312Packages.nocasedict
- python312Packages.nocasedict.dist
- python313Packages.nocasedict
- python313Packages.nocasedict.dist

---
### `aarch64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- nagiosPlugins.check_esxi_hardware
- python312Packages.pywbem
- python312Packages.pywbem.dist
- python313Packages.pywbem
- python313Packages.pywbem.dist

  :white_check_mark: 4 packages built:

- python312Packages.nocasedict
- python312Packages.nocasedict.dist
- python313Packages.nocasedict
- python313Packages.nocasedict.dist
