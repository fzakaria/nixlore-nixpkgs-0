From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sigtop: use pname instead of name
Date: Thu, 22 Jan 2026 08:39:02 +0000
Message-ID: <482614.patch.fd940bf1818c@nixpkgs.nixlore.dev>
In-Reply-To: <482614@nixpkgs.nixlore.dev>
References: <482614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482614/commits/fd940bf1818c81110350d5373973c6596befabc4
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sigtop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/sigtop/package.nix b/pkgs/by-name/si/sigtop/package.nix
index 8bfb19c9507d..8a4be7818da2 100644
--- a/pkgs/by-name/si/sigtop/package.nix
+++ b/pkgs/by-name/si/sigtop/package.nix
@@ -7,7 +7,7 @@
 }:
 
 buildGoModule rec {
-  name = "sigtop";
+  pname = "sigtop";
   version = "0.22.0";
 
   src = fetchFromGitHub {
