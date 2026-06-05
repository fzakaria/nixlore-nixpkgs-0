From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/32] kdePackages.partitionmanager: add `doc` output
Date: Fri, 05 Jun 2026 03:11:06 +0000
Message-ID: <528199.patch.7eb41a2d5dc1@nixpkgs.nixlore.dev>
In-Reply-To: <528199@nixpkgs.nixlore.dev>
References: <528199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528199/commits/7eb41a2d5dc174ea7fa5a0529155464ede4c3318
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/partitionmanager/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/kde/gear/partitionmanager/default.nix b/pkgs/kde/gear/partitionmanager/default.nix
index 9f36e91df58c..0221c9edf677 100644
--- a/pkgs/kde/gear/partitionmanager/default.nix
+++ b/pkgs/kde/gear/partitionmanager/default.nix
@@ -5,6 +5,11 @@
 mkKdeDerivation {
   pname = "partitionmanager";
 
+  outputs = [
+    "out"
+    "doc"
+  ];
+
   propagatedUserEnvPkgs = [ kpmcore ];
 
   passthru = {
