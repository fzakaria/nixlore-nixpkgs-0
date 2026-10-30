From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedpl: 2022.11.1 -> 2022.14.0
Date: Fri, 30 Oct 2026 00:11:23 +0000
Message-ID: <580501.c6511591604@nixpkgs.nixlore.dev>
In-Reply-To: <580501@nixpkgs.nixlore.dev>
References: <580501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580501#issuecomment-6511591604
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 580501 --extra-nixpkgs-config '{ packageOverrides = pkgs: { unified-memory-framework = pkgs.unified-memory-framework.overrideAttrs { doCheck = false; }; intel-llvm = pkgs.intel-llvm.overrideScope (final: prev: { unwrapped = prev.unwrapped.override { enableManpages = false; }; }); }; }'`
Commit: `a89bc59fe3d727b5b1d31896d17eef7f4fb786c2`

---
### `x86_64-linux`

  ✅ 1 package built:

- onedpl
