From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unified-memory-framework: fix check phase
Date: Mon, 26 Oct 2026 22:14:00 +0000
Message-ID: <578908.c6428584719@nixpkgs.nixlore.dev>
In-Reply-To: <578908@nixpkgs.nixlore.dev>
References: <578908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578908#issuecomment-6428584719
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578908 --additional-package pkgsRocm.unified-memory-framework --additional-package pkgsCuda.unified-memory-framework`
Commit: `04bcf623a00a231631b125e6ff31d7285edff47b`

---
### `x86_64-linux`

  ❌ 6 packages failed to build:

- onedpl
- oneMath
- generic-sycl-components
- intelLlvmStdenv
- intel-llvm
- blender-oneapi

  ✅ 2 packages built:

- unified-memory-framework (pkgsRocm.unified-memory-framework)
- pkgsCuda.unified-memory-framework
