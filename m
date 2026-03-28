From: "Andreas" <andreymockba@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] telemt: shorten description, mark as unfree
Date: Sat, 28 Mar 2026 01:18:08 +0000
Message-ID: <504272.patch.320a48ea52a3@nixpkgs.nixlore.dev>
In-Reply-To: <504272@nixpkgs.nixlore.dev>
References: <504272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504272/commits/320a48ea52a3feb41e82c486086d7c818b5d8a4e
X-GitHub-Login: C0BECTb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/telemt/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/telemt/package.nix b/pkgs/by-name/te/telemt/package.nix
index 04827ecd4fc1..7866585f6735 100644
--- a/pkgs/by-name/te/telemt/package.nix
+++ b/pkgs/by-name/te/telemt/package.nix
@@ -19,12 +19,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     mainProgram = "telemt";
-    description = "MTProxy for Telegram on Rust + Tokio";
+    description = "MTProxy for Telegram";
     homepage = "https://github.com/telemt/telemt";
     license = {
       shortName = "telemt-license";
       fullName = "TELEMT Public License 3";
       url = "https://github.com/telemt/telemt/blob/main/LICENSE";
+      free = false;
     };
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
