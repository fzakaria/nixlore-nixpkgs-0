From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] schismtracker: 20260524 -> 20261102
Date: Tue, 03 Nov 2026 13:16:55 +0000
Message-ID: <582678.patch.28eb9768bafd@nixpkgs.nixlore.dev>
In-Reply-To: <582678@nixpkgs.nixlore.dev>
References: <582678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582678/commits/28eb9768bafd8597e24288294d0ebba621fe56d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/schismtracker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/schismtracker/package.nix b/pkgs/by-name/sc/schismtracker/package.nix
index 048539f551b2..a99a63cd45f6 100644
--- a/pkgs/by-name/sc/schismtracker/package.nix
+++ b/pkgs/by-name/sc/schismtracker/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "schismtracker";
-  version = "20260524";
+  version = "20261102";
 
   src = fetchFromGitHub {
     owner = "schismtracker";
     repo = "schismtracker";
     tag = finalAttrs.version;
-    hash = "sha256-BohXd4AafM2odrAO/d25B7ZBKDLrmdzOtshlIJeYtZI=";
+    hash = "sha256-ijNyNGxTFEQQP+EaaGjvuqTfvGZVjVA4103mZMk63u4=";
   };
 
   # If we let it try to get the version from git, it will fail and fall back
