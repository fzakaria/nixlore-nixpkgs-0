From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic: fix install step on Darwin
Date: Thu, 09 Oct 2025 19:29:23 +0000
Message-ID: <449620.c3387228942@nixpkgs.nixlore.dev>
In-Reply-To: <449620@nixpkgs.nixlore.dev>
References: <449620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449620#issuecomment-3387228942
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449620`
Commit: [`f80e3942a3d4763e6ca8cd444d299d642a530935`](https://github.com/NixOS/nixpkgs/commit/f80e3942a3d4763e6ca8cd444d299d642a530935) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f80e3942a3d4763e6ca8cd444d299d642a530935..pull/449620/head))
Merge: [`965b839c4236fa52cbc1a02cca4634c4de9d737d`](https://github.com/NixOS/nixpkgs/commit/965b839c4236fa52cbc1a02cca4634c4de9d737d)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18386650738

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = true)

  :x: 16 packages failed to build:

- chickenPackages_5.chickenEggs.espeak
- ekho
- espeak (espeak-ng)
- gruut (python313Packages.gruut)
- gruut-ipa (python313Packages.gruut-ipa)
- gruut-ipa.dist (python313Packages.gruut-ipa.dist)
- gruut.dist (python313Packages.gruut.dist)
- piper-phonemize
- python312Packages.gruut
- python312Packages.gruut-ipa
- python312Packages.gruut-ipa.dist
- python312Packages.gruut.dist
- python312Packages.piper-phonemize
- python312Packages.piper-phonemize.dist
- python313Packages.piper-phonemize
- python313Packages.piper-phonemize.dist

  :white_check_mark: 1 package built:

- sonic

---
### `aarch64-darwin` (sandbox = true)

  :x: 18 packages failed to build:

- chickenPackages_5.chickenEggs.espeak
- ekho
- espeak (espeak-ng)
- gruut (python313Packages.gruut)
- gruut-ipa (python313Packages.gruut-ipa)
- gruut-ipa.dist (python313Packages.gruut-ipa.dist)
- gruut.dist (python313Packages.gruut.dist)
- piper-phonemize
- python312Packages.gruut
- python312Packages.gruut-ipa
- python312Packages.gruut-ipa.dist
- python312Packages.gruut.dist
- python312Packages.piper-phonemize
- python312Packages.piper-phonemize.dist
- python313Packages.piper-phonemize
- python313Packages.piper-phonemize.dist
- tts
- tts.dist

  :white_check_mark: 1 package built:

- sonic
