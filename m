From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlivePackages: external Java bytecode for 10 packages not flagged in meta.sourceProvenance
Date: Sun, 03 May 2026 12:30:17 +0000
Message-ID: <516092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516092
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

10 TeX Live packages include JAR files that are not compiled by Nixpkgs:
- albatross
- arara
- bib2gls
- ketcindy
- latex2nemeth
- pax
- tex4ht
- texosquery
- texplate
- tlcockpit

If we want to be 100% correct, we should either set `meta.sourceProvenance` to `binaryBytecode`, or compile the JAR files ourselves.

cc @veprbl

---
GitHub: https://github.com/NixOS/nixpkgs/issues/516092
