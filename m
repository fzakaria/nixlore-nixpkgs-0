From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanidm_1_10: 1.10.4 -> 1.10.5
Date: Sun, 02 Aug 2026 07:50:55 +0000
Message-ID: <548349.patch.939d0f3039a0@nixpkgs.nixlore.dev>
In-Reply-To: <548349@nixpkgs.nixlore.dev>
References: <548349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548349/commits/939d0f3039a001dd0d21e3574c38a78f93ee1032
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kanidm/kanidm/releases/tag/v1.10.5
https://github.com/kanidm/kanidm/security/advisories/GHSA-2pm5-6m23-h692

Fixes: GHSA-2pm5-6m23-h692
(cherry picked from commit 1bb58b274f3d0067bb462b1fb42e8c844f0b4712)
---
 pkgs/servers/kanidm/1_10.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/kanidm/1_10.nix b/pkgs/servers/kanidm/1_10.nix
index 079ef35443be..543296dd86f3 100644
--- a/pkgs/servers/kanidm/1_10.nix
+++ b/pkgs/servers/kanidm/1_10.nix
@@ -1,5 +1,5 @@
 import ./generic.nix {
-  version = "1.10.4";
-  hash = "sha256-+PutvVt7mqnZN+/vr0FwstB8JPuO3kJ4TSmX2Sx8WvA=";
-  cargoHash = "sha256-rfANfheiQnHEcbBODRW0nrPrlPdWQx3S7NmSQ50q010=";
+  version = "1.10.5";
+  hash = "sha256-mNdG5iPtnhwvy9PABaRPV6KQfvD+/ZKH2hC6Hfo0y48=";
+  cargoHash = "sha256-UE/jZaX/mEJUHBqsk2o0rBcocpoFg5XWAmVk4smm5mc=";
 }
