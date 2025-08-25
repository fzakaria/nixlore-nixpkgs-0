From: "EndermanbugZJFC" <175898536+Ezjfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] animdustry: revised meta for package
Date: Mon, 25 Aug 2025 15:47:20 +0000
Message-ID: <436806.patch.2c35a9b4e45f@nixpkgs.nixlore.dev>
In-Reply-To: <436806@nixpkgs.nixlore.dev>
References: <436806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436806/commits/2c35a9b4e45f9cb2801d7101c3c120b515e8adfc
X-GitHub-Login: Ezjfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit added the `mainProgram` attribute and changed the `unfree` license to `gpl3Only` after https://github.com/Anuken/animdustry/commit/ce2a5b7b58297b1fe9e7df52d429130e281cfc8d

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
Co-authored-by: EndermanbugZJFC <175898536+Ezjfc@users.noreply.github.com>
---
 pkgs/by-name/an/animdustry/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/animdustry/package.nix b/pkgs/by-name/an/animdustry/package.nix
index f55395e970f7..b158dce31c17 100644
--- a/pkgs/by-name/an/animdustry/package.nix
+++ b/pkgs/by-name/an/animdustry/package.nix
@@ -96,8 +96,9 @@ buildNimPackage (finalAttrs: {
     longDescription = ''
       The anime gacha bullet hell rhythm game that was created as a Mindustry (2022) April 1st event.
     '';
+    mainProgram = "animdustry";
     license = with lib.licenses; [
-      unfree
+      gpl3Only
       cc-by-30
       cc-by-nd-30
     ];
