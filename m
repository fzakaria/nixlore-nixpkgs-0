From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podofo{,0}: fix darwin build with std::from_chars polyform
Date: Mon, 19 Oct 2026 12:30:35 +0000
Message-ID: <575763.c6267250751@nixpkgs.nixlore.dev>
In-Reply-To: <575763@nixpkgs.nixlore.dev>
References: <575763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575763#issuecomment-6267250751
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575763`
Commit: [`f3f2cc43333e46d39ecce5f554f0df3e120e184a`](https://github.com/NixOS/nixpkgs/commit/f3f2cc43333e46d39ecce5f554f0df3e120e184a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f3f2cc43333e46d39ecce5f554f0df3e120e184a..pull/575763/head))
Merge: [`2e96841a0784b85f2c5eb0546da439b10525308f`](https://github.com/NixOS/nixpkgs/commit/2e96841a0784b85f2c5eb0546da439b10525308f)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/39219648071/attempts/1

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- calibre-no-speech
- sla2pdf
- calibre
- unbook
- convertx

  :white_check_mark: 11 packages built:

- cie-middleware-linux
- gimagereader
- gimagereader-qt
- horizon-eda
- krename
- pdfmixtool
- podofo
- podofo0
- python313Packages.horizon-eda
- python314Packages.horizon-eda
- scribus

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- sla2pdf
- unbook
- calibre
- convertx

  :white_check_mark: 12 packages built:

- cie-middleware-linux
- calibre-no-speech
- gimagereader
- gimagereader-qt
- horizon-eda
- krename
- pdfmixtool
- podofo
- podofo0
- python313Packages.horizon-eda
- python314Packages.horizon-eda
- scribus

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- cie-middleware-linux

  :white_check_mark: 3 packages built:

- pdfmixtool
- podofo
- podofo0
