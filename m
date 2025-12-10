From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.smolagents: split pytest checks to passthru.tests
Date: Wed, 10 Dec 2025 22:33:50 +0000
Message-ID: <469544.c3639232793@nixpkgs.nixlore.dev>
In-Reply-To: <469544@nixpkgs.nixlore.dev>
References: <469544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469544#issuecomment-3639232793
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 469544 -a python312Packages.smolagents.tests -a python313Packages.smolagents.tests`
Commit: [`b130c102f291d712ccd4831b58b02fadc508eb35`](https://github.com/NixOS/nixpkgs/commit/b130c102f291d712ccd4831b58b02fadc508eb35) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b130c102f291d712ccd4831b58b02fadc508eb35..pull/469544/head))
Merge: [`46388f7e7d03b31f08b62cef2b953e9ac341d8ba`](https://github.com/NixOS/nixpkgs/commit/46388f7e7d03b31f08b62cef2b953e9ac341d8ba)

Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/20113738775

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.smolagents.tests.pytest-check
- python312Packages.smolagents.tests.pytest-check.dist
- python312Packages.txtai
- python312Packages.txtai.dist

  :white_check_mark: 8 packages built:

- python312Packages.smolagents
- python312Packages.smolagents.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.smolagents.tests.pytest-check
- python313Packages.smolagents.tests.pytest-check.dist
- python313Packages.txtai
- python313Packages.txtai.dist

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.smolagents.tests.pytest-check
- python312Packages.smolagents.tests.pytest-check.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.smolagents.tests.pytest-check
- python313Packages.smolagents.tests.pytest-check.dist
- python313Packages.txtai
- python313Packages.txtai.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python312Packages.smolagents.tests.pytest-check
- python312Packages.smolagents.tests.pytest-check.dist
- python313Packages.smolagents.tests.pytest-check
- python313Packages.smolagents.tests.pytest-check.dist

  :white_check_mark: 4 packages built:

- python312Packages.smolagents
- python312Packages.smolagents.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python312Packages.smolagents.tests.pytest-check
- python312Packages.smolagents.tests.pytest-check.dist
- python313Packages.smolagents.tests.pytest-check
- python313Packages.smolagents.tests.pytest-check.dist

  :white_check_mark: 4 packages built:

- python312Packages.smolagents
- python312Packages.smolagents.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
