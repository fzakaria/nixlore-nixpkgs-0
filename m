From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.aotriton: 0.11.1b -> 0.12b (fix rocm torch builds)
Date: Mon, 28 Sep 2026 12:30:33 +0000
Message-ID: <562330.c5869861649@nixpkgs.nixlore.dev>
In-Reply-To: <562330@nixpkgs.nixlore.dev>
References: <562330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562330#issuecomment-5869861649
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --extra-nixpkgs-config '{ rocmSupport = true; }' --package pkgs.pkgsRocm.python314Packages.torch --package pkgs.pkgsRocm.python313Packages.torch --skip-package-regex .*(mysql-workbench|xyce)`
Commit: `07e08b05cb8b56aba43fdc0e39c30c4697d6571b`

---
### `x86_64-linux`

  ✅ 2 packages built:

- pkgs.pkgsRocm.python314Packages.torch
- pkgs.pkgsRocm.python313Packages.torch

Migraphx fixed here: https://github.com/NixOS/nixpkgs/pull/567659
