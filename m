From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] folo: add amadejkastelic to maintainers
Date: Tue, 30 Jun 2026 06:51:51 +0000
Message-ID: <536906.patch.8fe8b6275462@nixpkgs.nixlore.dev>
In-Reply-To: <536906@nixpkgs.nixlore.dev>
References: <536906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536906/commits/8fe8b62754627250740f95cc67c09ee6f0ae7c9a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 616539fe0e18948656ce14bc4380a27a9a7bce81)
---
 pkgs/by-name/fo/folo/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/folo/package.nix b/pkgs/by-name/fo/folo/package.nix
index 2f8def3e036d..097bbdf8a4fe 100644
--- a/pkgs/by-name/fo/folo/package.nix
+++ b/pkgs/by-name/fo/folo/package.nix
@@ -144,7 +144,10 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/RSSNext/Folo";
     changelog = "https://github.com/RSSNext/Folo/releases/tag/${src.tag}";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ iosmanthus ];
+    maintainers = with lib.maintainers; [
+      amadejkastelic
+      iosmanthus
+    ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "follow";
   };
