From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opensc: fix ill-defined escape sequence in version regex
Date: Tue, 10 Mar 2026 12:11:40 +0000
Message-ID: <498525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498525
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix warns about `\.` being an ill-defined escape in the updateScript version regex. Use `\\.` to properly escape the backslash so the regex still matches a literal dot.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/498525
base-commit: 5e88cffa9881d4d311df973400dd4018ada212b0
