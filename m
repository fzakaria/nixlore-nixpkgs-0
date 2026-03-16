From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/23] python313Packages.swh-core: (re) adopt
Date: Mon, 16 Mar 2026 07:08:21 +0000
Message-ID: <500321.patch.fba74f1dc22a@nixpkgs.nixlore.dev>
In-Reply-To: <500321@nixpkgs.nixlore.dev>
References: <500321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500321/commits/fba74f1dc22af09c6406b50d067188ac28e0d19a
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swh-core/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/swh-core/default.nix b/pkgs/development/python-modules/swh-core/default.nix
index 7af787f5e139..e84619a35532 100644
--- a/pkgs/development/python-modules/swh-core/default.nix
+++ b/pkgs/development/python-modules/swh-core/default.nix
@@ -130,6 +130,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://gitlab.softwareheritage.org/swh/devel/swh-core";
     license = lib.licenses.gpl3Only;
     mainProgram = "swh";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ drupol ];
   };
 })
