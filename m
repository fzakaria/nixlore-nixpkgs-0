From: "Evert Provoost" <evert@eprovst.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] multiviewer-for-f1: add eprovst as maintainer
Date: Wed, 28 Oct 2026 09:42:50 +0000
Message-ID: <579987.patch.fb0cc9cda0bf@nixpkgs.nixlore.dev>
In-Reply-To: <579987@nixpkgs.nixlore.dev>
References: <579987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579987/commits/fb0cc9cda0bf97fbaa672fd4e6e3eb398d9d10ea
X-GitHub-Login: eprovst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multiviewer-for-f1/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/multiviewer-for-f1/package.nix b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
index c2ab2926caa3..034490c9ebe5 100644
--- a/pkgs/by-name/mu/multiviewer-for-f1/package.nix
+++ b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
@@ -122,7 +122,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://multiviewer.app";
     downloadPage = "https://multiviewer.app/download";
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ babeuh ];
+    maintainers = with lib.maintainers; [
+      babeuh
+      eprovst
+    ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "multiviewer";
   };
