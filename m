From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ente-web: 1.2.20 -> 1.2.22
Date: Mon, 16 Feb 2026 15:36:23 +0000
Message-ID: <491080.patch.a84d676284c7@nixpkgs.nixlore.dev>
In-Reply-To: <491080@nixpkgs.nixlore.dev>
References: <491080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491080/commits/a84d676284c7cc1a338bf22cef222293d9cc2fd1
X-GitHub-Login: nicegamer7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3390388102c6697126d80615f48b626b62b60aa3)
---
 pkgs/by-name/en/ente-web/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/ente-web/package.nix b/pkgs/by-name/en/ente-web/package.nix
index 5b233d557d09..4f391c42b084 100644
--- a/pkgs/by-name/en/ente-web/package.nix
+++ b/pkgs/by-name/en/ente-web/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ente-web-${enteApp}";
-  version = "1.2.20";
+  version = "1.2.22";
 
   src = fetchFromGitHub {
     owner = "ente-io";
