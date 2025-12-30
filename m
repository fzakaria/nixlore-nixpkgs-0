From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] nixos/tests/ncps: Add aciceri as a maintainer
Date: Tue, 30 Dec 2025 22:10:45 +0000
Message-ID: <475423.patch.3b1e6d3a07b3@nixpkgs.nixlore.dev>
In-Reply-To: <475423@nixpkgs.nixlore.dev>
References: <475423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475423/commits/3b1e6d3a07b3a984e78cb29266e3325bf3b53aeb
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ncps-storage-s3.nix | 5 ++++-
 nixos/tests/ncps.nix            | 5 ++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/ncps-storage-s3.nix b/nixos/tests/ncps-storage-s3.nix
index 890158dd8c4a..57e23c4e1c9a 100644
--- a/nixos/tests/ncps-storage-s3.nix
+++ b/nixos/tests/ncps-storage-s3.nix
@@ -20,7 +20,10 @@ in
 {
   name = "ncps-storage-s3";
   meta = with lib.maintainers; {
-    maintainers = [ kalbasit ];
+    maintainers = [
+      aciceri
+      kalbasit
+    ];
   };
 
   nodes = {
diff --git a/nixos/tests/ncps.nix b/nixos/tests/ncps.nix
index 6f9ade50aa24..0daef543fbff 100644
--- a/nixos/tests/ncps.nix
+++ b/nixos/tests/ncps.nix
@@ -7,7 +7,10 @@
 {
   name = "ncps";
   meta = with lib.maintainers; {
-    maintainers = [ kalbasit ];
+    maintainers = [
+      aciceri
+      kalbasit
+    ];
   };
 
   nodes = {
