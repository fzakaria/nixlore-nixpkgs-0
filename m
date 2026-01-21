From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cgit: add sternenseemann as maintainer
Date: Wed, 21 Jan 2026 16:14:32 +0000
Message-ID: <482339.patch.107e1875e0b1@nixpkgs.nixlore.dev>
In-Reply-To: <482339@nixpkgs.nixlore.dev>
References: <482339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482339/commits/107e1875e0b1ac6dc96179e594c026b34be19750
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/cgit/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/version-management/cgit/default.nix b/pkgs/applications/version-management/cgit/default.nix
index 0a19bc2590c3..06b801a9dcbf 100644
--- a/pkgs/applications/version-management/cgit/default.nix
+++ b/pkgs/applications/version-management/cgit/default.nix
@@ -128,6 +128,7 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [
       bjornfor
       qyliss
+      sternenseemann
     ];
   };
 }
