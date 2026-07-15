From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.rocqnavi: 0.5.0 -> 0.5.1
Date: Wed, 15 Jul 2026 08:50:52 +0000
Message-ID: <542161.patch.d7cc6326a672@nixpkgs.nixlore.dev>
In-Reply-To: <542161@nixpkgs.nixlore.dev>
References: <542161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542161/commits/d7cc6326a67209e9fa2592edf98226527a358f87
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/rocqnavi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocq-modules/rocqnavi/default.nix b/pkgs/development/rocq-modules/rocqnavi/default.nix
index 1aa8484bd6ba..21457ac8515c 100644
--- a/pkgs/development/rocq-modules/rocqnavi/default.nix
+++ b/pkgs/development/rocq-modules/rocqnavi/default.nix
@@ -17,10 +17,10 @@ mkRocqDerivation {
     in
     with versions;
     switch rocq-core.rocq-version [
-      (case (range "9.0" "9.2") "0.5.0")
+      (case (range "9.0" "9.2") "0.5.1")
     ] null;
   release = {
-    "0.5.0".hash = "sha256-pmK4gD5ccerjr2UVgwGIVbjH/RiXdYQq79/XFetiHZg=";
+    "0.5.1".hash = "sha256-QfEP4qBbP0FLoxnjLe26tmZCpMg7Xu/gk6OXxL6Fdc4=";
   };
   releaseRev = v: "rocqnavi." + v;
 
