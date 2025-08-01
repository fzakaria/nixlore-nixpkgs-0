From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: k3s: package build is not reproducible
Date: Fri, 01 Aug 2025 21:15:26 +0000
Message-ID: <430225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430225
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

K3s package build is not reproducible.

Test with:

> nix build nixpkgs#k3s --rebuild --keep-failed

CC @NixOS/k3s

---
GitHub: https://github.com/NixOS/nixpkgs/issues/430225
