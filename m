From: "Alexander Foremny" <aforemny@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mo: add `meta.mainProgram`
Date: Tue, 27 Jan 2026 16:44:32 +0000
Message-ID: <484439.patch.5d413cedc409@nixpkgs.nixlore.dev>
In-Reply-To: <484439@nixpkgs.nixlore.dev>
References: <484439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484439/commits/5d413cedc40979afa3481cae25ae20d932b0d140
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mo/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mo/mo/package.nix b/pkgs/by-name/mo/mo/package.nix
index cd8d1c003d2a..e303dd2bc1ec 100644
--- a/pkgs/by-name/mo/mo/package.nix
+++ b/pkgs/by-name/mo/mo/package.nix
@@ -32,5 +32,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/tests-always-included/mo";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sheepforce ];
+    mainProgram = "mo";
   };
 }
