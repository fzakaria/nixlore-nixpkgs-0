From: "l1a" <l1a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] retch: init at 0.3.22
Date: Tue, 23 Jun 2026 22:34:36 +0000
Message-ID: <534754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534754
X-GitHub-Login: l1a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Checklist
- [x] Fits the `by-name` directory structure (placed under `pkgs/by-name/re/retch/package.nix`)

##### Description
This PR packages `retch` (version `0.3.22`), a fast, feature-rich system information fetcher written in Rust. It utilizes scoped threads to run slow external queries (GPU, battery, network, motherboard, cameras, etc.) in parallel.

For more details:
- Project Homepage: https://github.com/l1a/retch
- License: GPLv3

---
GitHub: https://github.com/NixOS/nixpkgs/pull/534754
base-commit: d49702903bbc1df3a9a0a814c3bb7b78f1697efe
