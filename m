From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] cgit: add sternenseemann as maintainer
Date: Sat, 24 Jan 2026 03:50:11 +0000
Message-ID: <483261.patch.107e1875e0b1@nixpkgs.nixlore.dev>
In-Reply-To: <483261@nixpkgs.nixlore.dev>
References: <483261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483261/commits/107e1875e0b1ac6dc96179e594c026b34be19750
X-GitHub-Login: brett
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
