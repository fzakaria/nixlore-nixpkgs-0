From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.raft: init at 26.08.00
Date: Sun, 18 Oct 2026 07:29:00 +0000
Message-ID: <575500.c6247143657@nixpkgs.nixlore.dev>
In-Reply-To: <575500@nixpkgs.nixlore.dev>
References: <575500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575500#issuecomment-6247143657
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575500 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --tests --package cudaPackages.raft.tests --package cudaPackages.raft.gpuCheck --package cudaPackages.raft`
Commit: `ed3a949aa8ac05edc5971d163bd70abf34e55984`

---
### `x86_64-linux`

  ✅ 2 tests built:

- cudaPackages.raft.tests.cmake-config
- cudaPackages.raft.gpuCheck.tests.cmake-config

  ✅ 2 packages built:

- cudaPackages.raft
- cudaPackages.raft.gpuCheck
