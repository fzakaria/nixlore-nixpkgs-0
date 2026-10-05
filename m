From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensubdiv: backport fix for CUDA 13 build; adopt
Date: Mon, 05 Oct 2026 13:45:17 +0000
Message-ID: <565893.c5995740689@nixpkgs.nixlore.dev>
In-Reply-To: <565893@nixpkgs.nixlore.dev>
References: <565893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565893#issuecomment-5995740689
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 565893 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --tests --package cudaPackages_12.pkgs.opensubdiv --package cudaPackages_13.pkgs.opensubdiv`
Commit: `21e971bdae59140b296d39ebece008b84c2d8134`

---
### `x86_64-linux`

  ✅ 2 packages built:

- cudaPackages_12.pkgs.opensubdiv
- cudaPackages_13.pkgs.opensubdiv
