From: "Robert Sliwinski" <r@sliwi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openscap: Add robsliwi as maintainer
Date: Thu, 10 Dec 2026 20:00:32 +0000
Message-ID: <600474.patch.5173e8f9faee@nixpkgs.nixlore.dev>
In-Reply-To: <600474@nixpkgs.nixlore.dev>
References: <600474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600474/commits/5173e8f9faee4cbbd407daf4130664ce0996f918
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openscap/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openscap/package.nix b/pkgs/by-name/op/openscap/package.nix
index 71ddd49870d0..d4e859b0b258 100644
--- a/pkgs/by-name/op/openscap/package.nix
+++ b/pkgs/by-name/op/openscap/package.nix
@@ -159,7 +159,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/OpenSCAP/openscap";
     changelog = "https://github.com/OpenSCAP/openscap/blob/${finalAttrs.src.rev}/NEWS";
     license = lib.licenses.lgpl21Only;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = with lib.maintainers; [
+      robsliwi
+      tochiaha
+    ];
     mainProgram = "oscap";
     platforms = lib.platforms.linux;
   };
