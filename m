From: "Marc Jakobi" <marc.jakobi@tiko.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lspmux: add mrcjkb to maintainers
Date: Mon, 27 Oct 2025 14:21:45 +0000
Message-ID: <456210.patch.28a58119302f@nixpkgs.nixlore.dev>
In-Reply-To: <456210@nixpkgs.nixlore.dev>
References: <456210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456210/commits/28a58119302fd0818700b3f4947ee60e01f30424
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lspmux/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ls/lspmux/package.nix b/pkgs/by-name/ls/lspmux/package.nix
index 84f7d1b7f85c..deeb333f59f3 100644
--- a/pkgs/by-name/ls/lspmux/package.nix
+++ b/pkgs/by-name/ls/lspmux/package.nix
@@ -23,6 +23,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "lspmux";
     homepage = "https://codeberg.org/p2502/lspmux";
     license = with licenses; [ eupl12 ];
-    maintainers = [ ];
+    maintainers = with maintainers; [ mrcjkb ];
   };
 })
