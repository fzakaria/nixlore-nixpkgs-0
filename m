From: "KaiStarkk" <KaiStarkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libretro.{pd777,gearcoleco}: move build hook comments; libretro.uzem: add maintainer
Date: Sat, 28 Nov 2026 05:07:03 +0000
Message-ID: <594453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594453
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realised the request @keenanweaver made in [#537212](https://github.com/NixOS/nixpkgs/pull/537212#discussion_r4559591433) and [#537221](https://github.com/NixOS/nixpkgs/pull/537221#discussion_r4559598855) also applied to these earlier cores I submitted, updating for consistency. As part of this I tested the before-and-after derivation hashes (both changed even though the shell commands stayed the same) and realised why we want to keep comments out of anything that reaches `postPatch`.

Also adding maintainer on the one core without an individual maintainer (`uzem`).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux (`libretro.pd777` and `libretro.gearcoleco`)

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/594453
base-commit: 512dec56c311125529a9170930691e6a62ca4d3e
