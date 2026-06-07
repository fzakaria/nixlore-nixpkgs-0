From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glm: fix version-hash missmatch
Date: Sun, 07 Jun 2026 18:01:34 +0000
Message-ID: <529213.patch.dee85d5b48a5@nixpkgs.nixlore.dev>
In-Reply-To: <529213@nixpkgs.nixlore.dev>
References: <529213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529213/commits/dee85d5b48a5bcc374fe81cb93d15ff5f2dcba53
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gl/glm/package.nix b/pkgs/by-name/gl/glm/package.nix
index dd8d9779f7e3..ee687f537b0a 100644
--- a/pkgs/by-name/gl/glm/package.nix
+++ b/pkgs/by-name/gl/glm/package.nix
@@ -4,7 +4,7 @@
 }:
 
 callPackage ./generic.nix rec {
-  version = "1.0.2";
+  version = "1.0.3";
 
   src = fetchFromGitHub {
     owner = "g-truc";
