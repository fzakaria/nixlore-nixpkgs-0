From: "Daniel Toubul" <contact@toubul.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Bump anytype version to 0.55.0
Date: Wed, 29 Apr 2026 17:01:30 +0000
Message-ID: <514791.patch.656c996b26be@nixpkgs.nixlore.dev>
In-Reply-To: <514791@nixpkgs.nixlore.dev>
References: <514791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514791/commits/656c996b26be018d5cdd83ee4ec2ef88de8853ef
X-GitHub-Login: realitymolder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anytype/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
index 140f6f504ae9..a6223447a98c 100644
--- a/pkgs/by-name/an/anytype/package.nix
+++ b/pkgs/by-name/an/anytype/package.nix
@@ -17,7 +17,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "anytype";
-  version = "0.54.11";
+  version = "0.55.0";
 
   src = fetchFromGitHub {
     owner = "anyproto";
