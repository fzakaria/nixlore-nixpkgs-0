From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stump: Add jvanbruegge as maintainer
Date: Mon, 07 Sep 2026 11:47:26 +0000
Message-ID: <560855.patch.93275c3f32d2@nixpkgs.nixlore.dev>
In-Reply-To: <560855@nixpkgs.nixlore.dev>
References: <560855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560855/commits/93275c3f32d203112c735d0a653b8549840bd0e8
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stump/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/st/stump/package.nix b/pkgs/by-name/st/stump/package.nix
index e3dc64d4d1a1..eff201dbb3a3 100644
--- a/pkgs/by-name/st/stump/package.nix
+++ b/pkgs/by-name/st/stump/package.nix
@@ -118,5 +118,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     platforms = [ "x86_64-linux" ];
     mainProgram = "stump_server";
+    maintainers = with lib.maintainers; [ jvanbruegge ];
   };
 })
