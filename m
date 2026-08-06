From: "cassandracomar" <cassandracomar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pinnacle: pin libdisplay-info version for config
Date: Thu, 06 Aug 2026 13:06:48 +0000
Message-ID: <549870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549870
X-GitHub-Login: cassandracomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the rust config builder also takes libdisplay-info and also needs to be pinned back at v0.3.

example build failure:
https://nixbot.nix-community.org/repos/github/nix-community/home-manager/builds/571/logs/default.nixbot.x86_64-linux.test-chunk-22

## Things done

this just carries over a fix from the main package to the build helper. it's minimal impact.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/549870
base-commit: d4dd624542e353acbeb0e884517dffc891602e3a
