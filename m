From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pegasus-frontend: add irgolic as maintainer
Date: Fri, 04 Sep 2026 14:30:20 +0000
Message-ID: <559911.patch.a6df94e8e269@nixpkgs.nixlore.dev>
In-Reply-To: <559911@nixpkgs.nixlore.dev>
References: <559911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559911/commits/a6df94e8e26901238e7eba9af638ef464f891c39
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pegasus-frontend/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pe/pegasus-frontend/package.nix b/pkgs/by-name/pe/pegasus-frontend/package.nix
index 942dc0b24d22..ba3a2daea15d 100644
--- a/pkgs/by-name/pe/pegasus-frontend/package.nix
+++ b/pkgs/by-name/pe/pegasus-frontend/package.nix
@@ -44,7 +44,10 @@ stdenv.mkDerivation {
     mainProgram = "pegasus-fe";
     homepage = "https://pegasus-frontend.org/";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ tengkuizdihar ];
+    maintainers = with lib.maintainers; [
+      tengkuizdihar
+      irgolic
+    ];
     platforms = lib.platforms.linux;
   };
 }
