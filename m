From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dcp: 0.27.4 -> 0.27.5
Date: Thu, 26 Nov 2026 15:24:17 +0000
Message-ID: <593687.patch.02a3dc76a6da@nixpkgs.nixlore.dev>
In-Reply-To: <593687@nixpkgs.nixlore.dev>
References: <593687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593687/commits/02a3dc76a6da9b7fd5d29408e4141a8492b3bba4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dc/dcp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dc/dcp/package.nix b/pkgs/by-name/dc/dcp/package.nix
index f2e14b154854..d521a1c3d8a9 100644
--- a/pkgs/by-name/dc/dcp/package.nix
+++ b/pkgs/by-name/dc/dcp/package.nix
@@ -15,13 +15,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "dcp";
-  version = "0.27.4";
+  version = "0.27.5";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "dcp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yzog2KPKSZAsiPUIenkMOpjh40aOiGtBTJb5nE4tZF8=";
+    hash = "sha256-ppAiDrX5XNj2tmvKcDKQsG+Lt6fFW0BE65gJRmDZucg=";
   };
 
   vendorHash = "sha256-Aq7yj3CJ9OiyEi7rEHWpOn9nkshcWrCMASzt5a2lvsI=";
