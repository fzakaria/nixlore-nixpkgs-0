From: "Marc Jakobi" <marc.jakobi@tiko.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lspmux: remove norfair from maintainers
Date: Mon, 27 Oct 2025 14:21:44 +0000
Message-ID: <456210.patch.5f53f8971e12@nixpkgs.nixlore.dev>
In-Reply-To: <456210@nixpkgs.nixlore.dev>
References: <456210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456210/commits/5f53f8971e1228b2e86ead1f261bce651d790a49
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lspmux/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ls/lspmux/package.nix b/pkgs/by-name/ls/lspmux/package.nix
index 2c0f6d4a604d..84f7d1b7f85c 100644
--- a/pkgs/by-name/ls/lspmux/package.nix
+++ b/pkgs/by-name/ls/lspmux/package.nix
@@ -23,6 +23,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "lspmux";
     homepage = "https://codeberg.org/p2502/lspmux";
     license = with licenses; [ eupl12 ];
-    maintainers = with maintainers; [ norfair ];
+    maintainers = [ ];
   };
 })
