From: "pinpox" <git@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bc: add pinpox to maintainers
Date: Mon, 05 Oct 2026 14:56:18 +0000
Message-ID: <570540.patch.098f0a44ab17@nixpkgs.nixlore.dev>
In-Reply-To: <570540@nixpkgs.nixlore.dev>
References: <570540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570540/commits/098f0a44ab17e699df9cf65d7f37b6cb149307a9
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bc/bc/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bc/bc/package.nix b/pkgs/by-name/bc/bc/package.nix
index 20e27fa528c6..92a8cce48f63 100644
--- a/pkgs/by-name/bc/bc/package.nix
+++ b/pkgs/by-name/bc/bc/package.nix
@@ -53,5 +53,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.all;
     mainProgram = "bc";
+    maintainers = with lib.maintainers; [ pinpox ];
   };
 })
