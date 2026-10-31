From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lhapdf: 6.5.5 -> 6.5.6
Date: Sat, 31 Oct 2026 10:44:42 +0000
Message-ID: <497411.c6542380802@nixpkgs.nixlore.dev>
In-Reply-To: <497411@nixpkgs.nixlore.dev>
References: <497411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497411#issuecomment-6542380802
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 497411 --eval local`
Commit: [`d6698468791fc57c66b98493278698ea76895d38`](https://github.com/NixOS/nixpkgs/commit/d6698468791fc57c66b98493278698ea76895d38) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d6698468791fc57c66b98493278698ea76895d38..pull/497411/head))
Merge: [`e32bb523119a46418f21a9e976959518380f3aad`](https://github.com/NixOS/nixpkgs/commit/e32bb523119a46418f21a9e976959518380f3aad)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41190817755/attempts/1

---
### `x86_64-linux`

  :x: 17 packages failed to build:

- apfel
- fastnlo-toolkit
- applgrid
- lhapdf (python314Packages.lhapdf)
- apfelgrid
- nnpdf (python314Packages.nnpdf)
- pythia
- mcfm
- python313Packages.lhapdf
- python313Packages.nnpdf
- herwig
- sacrifice
- sherpa
- thepeg
- xfitter
- python314Packages.fastnlo-toolkit
- python313Packages.fastnlo-toolkit

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- herwig

  :x: 15 packages failed to build:

- apfel
- fastnlo-toolkit
- lhapdf (python314Packages.lhapdf)
- nnpdf (python314Packages.nnpdf)
- pythia
- python313Packages.fastnlo-toolkit
- python313Packages.lhapdf
- python313Packages.nnpdf
- applgrid
- python314Packages.fastnlo-toolkit
- sherpa
- sacrifice
- apfelgrid
- xfitter
- thepeg

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 4 packages marked as broken and skipped:

- fastnlo-toolkit
- python313Packages.fastnlo-toolkit
- python314Packages.fastnlo-toolkit
- sacrifice

  :x: 10 packages failed to build:

- apfel
- apfelgrid
- applgrid
- lhapdf (python314Packages.lhapdf)
- nnpdf (python314Packages.nnpdf)
- pythia
- python313Packages.lhapdf
- python313Packages.nnpdf
- sherpa
- xfitter
