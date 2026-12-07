From: "FatngatirBilek" <fathirbimashabri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] _9router: add fatngatirbilek as maintainer
Date: Mon, 07 Dec 2026 06:59:00 +0000
Message-ID: <598636.patch.86c5c2114d49@nixpkgs.nixlore.dev>
In-Reply-To: <598636@nixpkgs.nixlore.dev>
References: <598636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598636/commits/86c5c2114d494f608d57de5b5340b58f49e9712f
X-GitHub-Login: FatngatirBilek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_9/_9router/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/_9/_9router/package.nix b/pkgs/by-name/_9/_9router/package.nix
index 814ea01b9ec7..fd2c3eb2f32e 100644
--- a/pkgs/by-name/_9/_9router/package.nix
+++ b/pkgs/by-name/_9/_9router/package.nix
@@ -46,7 +46,10 @@ buildNpmPackage (finalAttrs: {
     downloadPage = "https://www.npmjs.com/package/9router";
     changelog = "https://github.com/decolua/9router/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ imcvampire ];
+    maintainers = with lib.maintainers; [
+      imcvampire
+      fatngatirbilek
+    ];
     mainProgram = "9router";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
   };
