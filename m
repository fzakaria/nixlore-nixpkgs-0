From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] .github/workflows: Remove 25.11 workflows
Date: Wed, 01 Jul 2026 13:20:50 +0000
Message-ID: <537421.patch.5e35bc8c1bab@nixpkgs.nixlore.dev>
In-Reply-To: <537421@nixpkgs.nixlore.dev>
References: <537421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537421/commits/5e35bc8c1bab3d13d3dcc44a4587bbed93e13c3f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS 25.11 is end-of-life.

(cherry picked from commit 976c1f007e4589f4850994a00d04a0f706a1d416)
---
 .github/workflows/periodic-merge-24h.yml | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/.github/workflows/periodic-merge-24h.yml b/.github/workflows/periodic-merge-24h.yml
index 3aac3ccf8b73..d14c482df755 100644
--- a/.github/workflows/periodic-merge-24h.yml
+++ b/.github/workflows/periodic-merge-24h.yml
@@ -31,12 +31,6 @@ jobs:
       max-parallel: 1
       matrix:
         pairs:
-          - from: release-25.11
-            into: staging-next-25.11
-          - from: staging-next-25.11
-            into: staging-25.11
-          - from: release-25.11
-            into: staging-nixos-25.11
           - from: release-26.05
             into: staging-next-26.05
           - from: staging-next-26.05
