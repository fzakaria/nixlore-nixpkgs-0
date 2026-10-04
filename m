From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightgbm: fix build, remove `cudatoolkit`
Date: Sun, 04 Oct 2026 03:54:23 +0000
Message-ID: <570038.c5976319397@nixpkgs.nixlore.dev>
In-Reply-To: <570038@nixpkgs.nixlore.dev>
References: <570038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570038#issuecomment-5976319397
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 570038 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --tests`
Commit: `2ff7d86de582ed7d507c8ccc27f4264d3082a108`

---
### `x86_64-linux`

  ✅ 1 test built:

- lightgbm.tests.pythonPackage

  ✅ 1 package built:

- lightgbm
