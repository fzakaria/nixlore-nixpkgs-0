From: "kp2pml30" <kp2pml30@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lief: 0.17.0 -> 0.17.6
Date: Fri, 03 Jul 2026 04:55:16 +0000
Message-ID: <538024.patch.755201c866fb@nixpkgs.nixlore.dev>
In-Reply-To: <538024@nixpkgs.nixlore.dev>
References: <538024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538024/commits/755201c866fb7d77fe858124891840151845a863
X-GitHub-Login: kp2pml30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog https://github.com/lief-project/LIEF/releases/tag/0.17.6
---
 pkgs/by-name/li/lief/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lief/package.nix b/pkgs/by-name/li/lief/package.nix
index d91399f0d52e..f23cf1b57992 100644
--- a/pkgs/by-name/li/lief/package.nix
+++ b/pkgs/by-name/li/lief/package.nix
@@ -20,13 +20,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "lief";
-  version = "0.17.0";
+  version = "0.17.6";
 
   src = fetchFromGitHub {
     owner = "lief-project";
     repo = "LIEF";
     tag = finalAttrs.version;
-    hash = "sha256-icwRW9iY/MiG/x3VHqRfAU2Yk4q2hXLJsfN5Lwx37gw=";
+    hash = "sha256-WcWKGIQIGngfzW+VnrZEnRPX2w4syNw+so2aqwSgecw=";
   };
 
   outputs = [
