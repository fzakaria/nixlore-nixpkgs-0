From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/23] python313Packages.swh-shard: (re) adopt
Date: Mon, 16 Mar 2026 07:08:35 +0000
Message-ID: <500321.patch.2aea71346b21@nixpkgs.nixlore.dev>
In-Reply-To: <500321@nixpkgs.nixlore.dev>
References: <500321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500321/commits/2aea71346b21353dcaa35da88b8889db2a664f77
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swh-shard/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/swh-shard/default.nix b/pkgs/development/python-modules/swh-shard/default.nix
index 77081e120d08..cefb105097a4 100644
--- a/pkgs/development/python-modules/swh-shard/default.nix
+++ b/pkgs/development/python-modules/swh-shard/default.nix
@@ -80,6 +80,9 @@ buildPythonPackage (finalAttrs: {
     description = "Shard File Format for the Software Heritage Object Storage";
     homepage = "https://gitlab.softwareheritage.org/swh/devel/swh-shard";
     license = lib.licenses.gpl3Only;
-    maintainers = [ lib.maintainers.dotlambda ];
+    maintainers = with lib.maintainers; [
+      dotlambda
+      drupol
+    ];
   };
 })
