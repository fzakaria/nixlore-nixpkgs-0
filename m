From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages: NVPL packages have the wrong redistName
Date: Fri, 30 Jan 2026 01:36:43 +0000
Message-ID: <485205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485205
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NVPL packages have the wrong redistName (`cuda`), so the selection of a `release` fails and defaults to `null`, preventing the packages from being built.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/485205
