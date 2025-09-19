From: "elpdt852" <elpdt852@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix IFD in nix-snapshotter passthru by stop depending on package.nix from source repo
Date: Fri, 19 Sep 2025 12:59:12 +0000
Message-ID: <444336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444336
X-GitHub-Login: elpdt852
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow up from: https://github.com/NixOS/nixpkgs/pull/435744#issuecomment-3312057361

Fixes the following problems:
- We introduced a dependency to package.nix (globset) which breaks the callPackage in nixpkgs
- We introduced IFD via callPackage "${src}/..."

Apologies, I didn't know better!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/444336
base-commit: 68774bdff8f7eca37fb29a9ad25818fdfc8fb414
