From: "wenjin" <hewenjin94@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jdt-language-server: add wenjinnn to maintainers
Date: Sun, 12 Oct 2025 03:45:20 +0000
Message-ID: <451220.patch.93b6b90bb69b@nixpkgs.nixlore.dev>
In-Reply-To: <451220@nixpkgs.nixlore.dev>
References: <451220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451220/commits/93b6b90bb69b8672c4b6d26108d2f9b56b63abb7
X-GitHub-Login: wenjinnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jd/jdt-language-server/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/jd/jdt-language-server/package.nix b/pkgs/by-name/jd/jdt-language-server/package.nix
index b2ee06595b5c..d1acfbb0f345 100644
--- a/pkgs/by-name/jd/jdt-language-server/package.nix
+++ b/pkgs/by-name/jd/jdt-language-server/package.nix
@@ -60,7 +60,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Java language server";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.epl20;
-    maintainers = with lib.maintainers; [ matt-snider ];
+    maintainers = with lib.maintainers; [
+      matt-snider
+      wenjinnn
+    ];
     platforms = lib.platforms.all;
     mainProgram = "jdtls";
   };
