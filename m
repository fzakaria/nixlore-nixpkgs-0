From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] glm: fix version-hash missmatch
Date: Mon, 08 Jun 2026 20:07:34 +0000
Message-ID: <529644.patch.dee85d5b48a5@nixpkgs.nixlore.dev>
In-Reply-To: <529644@nixpkgs.nixlore.dev>
References: <529644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529644/commits/dee85d5b48a5bcc374fe81cb93d15ff5f2dcba53
X-GitHub-Login: singhc7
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
