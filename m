From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build maven from source
Date: Mon, 13 Apr 2026 13:30:40 +0000
Message-ID: <509571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509571
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar to ant We currently use the upstream-provided maven builds.

depend on https://github.com/NixOS/nixpkgs/issues/353512

Here is a proof of concept of building maven 3.3.9 from ant in nix. Still need to work on dependencies. https://github.com/mio-19/repo/blob/c92370afd3e6c548af0371bd14a7bc2a4430044b/libs/maven_3_3_9_ant/package.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/509571
