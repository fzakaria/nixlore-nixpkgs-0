From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rpkg: 1.69 -> 1.70
Date: Tue, 03 Nov 2026 00:52:25 +0000
Message-ID: <582490.patch.b6091f245103@nixpkgs.nixlore.dev>
In-Reply-To: <582490@nixpkgs.nixlore.dev>
References: <582490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582490/commits/b6091f2451036dc5d82e0ccfc03fb9e42335898d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rpkg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rpkg/default.nix b/pkgs/development/python-modules/rpkg/default.nix
index ddf010193b52..f89d218837d9 100644
--- a/pkgs/development/python-modules/rpkg/default.nix
+++ b/pkgs/development/python-modules/rpkg/default.nix
@@ -16,12 +16,12 @@
 
 buildPythonPackage rec {
   pname = "rpkg";
-  version = "1.69";
+  version = "1.70";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-F+EgJJYeIONhz9dn1UsQPzgAmQTo4dqXzPxFFDXNT8s=";
+    hash = "sha256-dAMhK1DhUxGMq36+LRp/L3OEaSfn0FwZq01yGRTZ2Uo=";
   };
 
   build-system = [ hatchling ];
