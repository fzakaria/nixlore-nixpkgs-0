From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] somo: 1.1.0 -> 1.3.0
Date: Tue, 16 Sep 2025 15:50:36 +0000
Message-ID: <439590.c3299380831@nixpkgs.nixlore.dev>
In-Reply-To: <439590@nixpkgs.nixlore.dev>
References: <439590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439590#issuecomment-3299380831
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the hint! I had seen `NIX_REDIRECTS` used in some code, but it didn't work for me since I wasn't aware that it also required libredirect.
Adding `libredirect.hook` seems fixed the issue, and the `checkPhase` is now passing. :pray:

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439590`
Commit: `d535ec48b8c35082fe861589f1e4c6ef67bdeaa9`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- somo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- somo

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- somo
