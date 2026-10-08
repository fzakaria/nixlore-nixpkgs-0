From: "Zebradil" <Zebradil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/github-runners: drop node20 from nodeRuntimes
Date: Thu, 08 Oct 2026 10:13:50 +0000
Message-ID: <571672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571672
X-GitHub-Login: Zebradil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The github-runner package on master accepts only "node24" in
nodeRuntimes: Node.js 20 reached EOL and nodejs_20 was removed
(#541445), and package.nix asserts that every entry is "node24".

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571672
base-commit: 364ac81d3639e7017e10cdd087c74dce4d3a3595
