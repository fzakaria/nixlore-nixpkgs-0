From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cocoon: 0.15 -> 0.15.1
Date: Fri, 04 Dec 2026 13:23:55 +0000
Message-ID: <597502.patch.c9aaa6e65c41@nixpkgs.nixlore.dev>
In-Reply-To: <597502@nixpkgs.nixlore.dev>
References: <597502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597502/commits/c9aaa6e65c41dd93b9640dc8f016d7b0980aaa46
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cocoon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cocoon/package.nix b/pkgs/by-name/co/cocoon/package.nix
index e508d1072945..622ea42cadbf 100644
--- a/pkgs/by-name/co/cocoon/package.nix
+++ b/pkgs/by-name/co/cocoon/package.nix
@@ -8,13 +8,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "cocoon";
-  version = "0.15";
+  version = "0.15.1";
 
   src = fetchFromGitHub {
     owner = "haileyok";
     repo = "cocoon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JTDNouOEm+zo+sr+hTPmttd6JvAkaodkjWU9XSRhg5M=";
+    hash = "sha256-lpfD0JnMdnygs8NRHfGuWbA2e5ywoAXiIcZUvZExu+k=";
   };
 
   ldflags = [
