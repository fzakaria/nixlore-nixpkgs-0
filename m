From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] [python-updates] Recurse into python314Packages
Date: Tue, 18 Nov 2025 01:09:20 +0000
Message-ID: <462746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462746
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this PR we w ill
- stop recursing into python312Packages
- start recursing in to python314Packages
- <del>fuck around</del>
- <del>and eventually find out</del>

Jobset: https://hydra.lossy.network/jobset/nixpkgs/python-updates (x86_64-linux only)
Eval Reports: https://shells.darmstadt.ccc.de/~hexa/896.html

---
GitHub: https://github.com/NixOS/nixpkgs/pull/462746
base-commit: e7ef16fd8360c92d33beeda8867130a05322a189
