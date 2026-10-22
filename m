From: "Nivalux" <nivalux@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vrrtest: add maintainer nivalux
Date: Thu, 22 Oct 2026 10:46:04 +0000
Message-ID: <577277.patch.116bbd766d12@nixpkgs.nixlore.dev>
In-Reply-To: <577277@nixpkgs.nixlore.dev>
References: <577277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577277/commits/116bbd766d123e8dc8d35c573e46e90cdb86322e
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vr/vrrtest/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vr/vrrtest/package.nix b/pkgs/by-name/vr/vrrtest/package.nix
index 1396b85056a6..e08a2fcdff80 100644
--- a/pkgs/by-name/vr/vrrtest/package.nix
+++ b/pkgs/by-name/vr/vrrtest/package.nix
@@ -41,7 +41,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/Nixola/VRRTest";
     license = lib.licenses.zlib;
     mainProgram = "vrrtest";
-    maintainers = with lib.maintainers; [ justinlime ];
+    maintainers = with lib.maintainers; [
+      justinlime
+      nivalux
+    ];
     inherit (love.meta) platforms;
   };
 })
