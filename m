From: "LazyStability" <LazilyStable@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] epub2txt2: add maintainer
Date: Thu, 22 Oct 2026 22:23:21 +0000
Message-ID: <577554.patch.93d764a728a4@nixpkgs.nixlore.dev>
In-Reply-To: <577554@nixpkgs.nixlore.dev>
References: <577554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577554/commits/93d764a728a40cd4e591ca278dacf87f1dbcd112
X-GitHub-Login: LazyStability
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ep/epub2txt2/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ep/epub2txt2/package.nix b/pkgs/by-name/ep/epub2txt2/package.nix
index f66645095dab..5c70db452a5e 100644
--- a/pkgs/by-name/ep/epub2txt2/package.nix
+++ b/pkgs/by-name/ep/epub2txt2/package.nix
@@ -25,7 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/kevinboone/epub2txt2";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.leonid ];
+    maintainers = [
+      lib.maintainers.leonid
+      lib.maintainers.LazilyStableProton
+    ];
     mainProgram = "epub2txt";
   };
 })
