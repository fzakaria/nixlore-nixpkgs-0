From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghatm: 1.0.0 -> 1.0.1-0
Date: Tue, 26 May 2026 18:23:53 +0000
Message-ID: <524534.patch.b56aea54dfbc@nixpkgs.nixlore.dev>
In-Reply-To: <524534@nixpkgs.nixlore.dev>
References: <524534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524534/commits/b56aea54dfbc65076fb5c81181c7bff2998bbe69
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghatm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/ghatm/package.nix b/pkgs/by-name/gh/ghatm/package.nix
index 2adbb39e7ce5..2fb9e8126e23 100644
--- a/pkgs/by-name/gh/ghatm/package.nix
+++ b/pkgs/by-name/gh/ghatm/package.nix
@@ -9,16 +9,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "ghatm";
-  version = "1.0.0";
+  version = "1.0.1-0";
 
   src = fetchFromGitHub {
     owner = "suzuki-shunsuke";
     repo = "ghatm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MX1VilyfxJ9GKIkDSGeAE007DyjPkWL5W4b08EqAyC4=";
+    hash = "sha256-AEOenCJHaQQF5uNzEkLWPoCUk43DPM9O9waiSW3fryE=";
   };
 
-  vendorHash = "sha256-CQ2HAyBuULKbmGdJ9RmPYFr2nZYxDePoJu+k8cjKxpk=";
+  vendorHash = "sha256-y3pUBKLDiEz9O/kMguPuGg9VO6LUsCvCE5YtEKSaRXY=";
 
   ldflags = [
     "-s"
