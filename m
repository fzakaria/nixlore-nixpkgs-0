From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Replace CoreUtils in Stdenv with Uutils-CoreUtils in stdenv and other tools
Date: Sun, 07 Sep 2025 06:13:48 +0000
Message-ID: <440833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440833
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As Discussed in a [previous issue](https://github.com/NixOS/nixpkgs/issues/402632#issuecomment-3258518447 ) it would be worth it rather than doing a module. it would be better to start with the build tools in stdenv and wrapBinTools
Note this is a big issue and will require prs to merged in via staging (large rebuilds).

CC @NixOS/stdenv & @SigmaSquadron

---
GitHub: https://github.com/NixOS/nixpkgs/issues/440833
