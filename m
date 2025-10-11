From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {libsForQt5.rlottie-qml,lomiri.teleports}: Fix dependency on rlottie being built via CMake
Date: Sat, 11 Oct 2025 10:34:02 +0000
Message-ID: <448838.c3393172435@nixpkgs.nixlore.dev>
In-Reply-To: <448838@nixpkgs.nixlore.dev>
References: <448838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448838#issuecomment-3393172435
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 448838`
Commit: `0c64416e151010fee077362c3b2b77ce2bae6305`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- lomiri.teleports

  :white_check_mark: 3 packages built:

- libsForQt5.rlottie-qml
- libsForQt5.rlottie-qml.dev
- nixpkgs-manual

---

TELEports fails due to CMake 4 reasons now, will be fixed in #450821.
