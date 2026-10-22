From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github: migrate macos runner to macos-15
Date: Thu, 22 Oct 2026 23:59:45 +0000
Message-ID: <577574.patch.efe4e808bb8f@nixpkgs.nixlore.dev>
In-Reply-To: <577574@nixpkgs.nixlore.dev>
References: <577574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577574/commits/efe4e808bb8fb48ceef134f531f49bfb8fb244de
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub is retiring macOS 14 runners on November 2, 2026, with
brownouts already in place.

https://github.com/actions/runner-images/issues/13518
(cherry picked from commit fb0b1d025b009c4c26ca180564caf5ae4a87d5ec)
---
 .github/workflows/build.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index 62710a889b2f..cd067e5722e4 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -41,7 +41,7 @@ jobs:
             system: aarch64-linux
             builds: [shell, manual-nixos, manual-nixpkgs]
             desc: shell, docs
-          - runner: macos-14
+          - runner: macos-15
             system: aarch64-darwin
             builds: [shell]
             desc: shell
