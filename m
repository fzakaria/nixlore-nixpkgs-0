From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/32] kdePackages.powerdevil: add `doc` output
Date: Fri, 05 Jun 2026 03:11:12 +0000
Message-ID: <528199.patch.d642bfe88401@nixpkgs.nixlore.dev>
In-Reply-To: <528199@nixpkgs.nixlore.dev>
References: <528199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528199/commits/d642bfe88401bbc71baad9f883ca376c79061fc5
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/powerdevil/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/kde/plasma/powerdevil/default.nix b/pkgs/kde/plasma/powerdevil/default.nix
index 2c12c45cddfd..1b4ce4b9ea11 100644
--- a/pkgs/kde/plasma/powerdevil/default.nix
+++ b/pkgs/kde/plasma/powerdevil/default.nix
@@ -7,6 +7,11 @@
 mkKdeDerivation {
   pname = "powerdevil";
 
+  outputs = [
+    "out"
+    "doc"
+  ];
+
   patches = [
     # https://invent.kde.org/plasma/powerdevil/-/merge_requests/601
     ./rb-batterymonitor.patch
