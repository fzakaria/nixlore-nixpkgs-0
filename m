From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/33] harmonoid: make use of `lib.licenses.mkLicense`
Date: Mon, 28 Sep 2026 21:05:05 +0000
Message-ID: <568021.patch.305acfd7a78d@nixpkgs.nixlore.dev>
In-Reply-To: <568021@nixpkgs.nixlore.dev>
References: <568021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568021/commits/305acfd7a78d943a3617960bc243cd9b110ae881
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harmonoid/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/harmonoid/package.nix b/pkgs/by-name/ha/harmonoid/package.nix
index 39de6c86ab09..5ee7b5220193 100644
--- a/pkgs/by-name/ha/harmonoid/package.nix
+++ b/pkgs/by-name/ha/harmonoid/package.nix
@@ -95,7 +95,8 @@ stdenv.mkDerivation (finalAttrs: {
       "aarch64-linux"
       "aarch64-darwin"
     ];
-    license = {
+    license = lib.licenses.mkLicense {
+      shortName = "polyFormStrict100";
       fullName = "PolyForm Strict License 1.0.0";
       url = "https://polyformproject.org/licenses/strict/1.0.0/";
       free = false;
