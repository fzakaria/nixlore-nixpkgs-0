From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vampire: 5.1.0 -> 5.1.2
Date: Tue, 01 Dec 2026 09:35:58 +0000
Message-ID: <596031.patch.70fc4c67e816@nixpkgs.nixlore.dev>
In-Reply-To: <596031@nixpkgs.nixlore.dev>
References: <596031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596031/commits/70fc4c67e816b8cb62330505d352ef4f319b781c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0fb8fc2c2fb17bff8ff838f1251a0501f1b096eb)
---
 pkgs/by-name/va/vampire/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/vampire/package.nix b/pkgs/by-name/va/vampire/package.nix
index 55601ae57f04..6bb1ce27ec27 100644
--- a/pkgs/by-name/va/vampire/package.nix
+++ b/pkgs/by-name/va/vampire/package.nix
@@ -20,7 +20,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "vampire";
-  version = "5.1.0";
+  version = "5.1.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "vprover";
     repo = "vampire";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zPE2GmaHupBhyPEZFcoRADzClPKYydlJ74dNkyQpJa8=";
+    hash = "sha256-ct8frl086sa7RzrywA5RlqyYlTxKEZoQ9lzREOS3NtE=";
     fetchSubmodules = true;
   };
 
