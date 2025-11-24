From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release: fix formatting
Date: Mon, 24 Nov 2025 20:56:20 +0000
Message-ID: <464697.patch.7909a84a0a2e@nixpkgs.nixlore.dev>
In-Reply-To: <464697@nixpkgs.nixlore.dev>
References: <464697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464697/commits/7909a84a0a2e7a30ffde6558f97f4237f7ad70d1
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index cf21f2ea514e..c2c3619a300b 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -30,7 +30,8 @@ let
 
   version = fileContents ../.version;
   versionSuffix =
-    (if stableBranch then "." else "beta") + "${toString nixpkgs.revCount - 901827}.${nixpkgs.shortRev}";
+    (if stableBranch then "." else "beta")
+    + "${toString nixpkgs.revCount - 901827}.${nixpkgs.shortRev}";
 
   # Run the tests for each platform.  You can run a test by doing
   # e.g. ‘nix-build release.nix -A tests.login.x86_64-linux’,
