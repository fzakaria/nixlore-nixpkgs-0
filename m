From: "polyfloyd" <floyd@polyfloyd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lief: 0.16.6 -> 0.17.0
Date: Tue, 16 Sep 2025 15:27:39 +0000
Message-ID: <443471.patch.f49c602fc3b2@nixpkgs.nixlore.dev>
In-Reply-To: <443471@nixpkgs.nixlore.dev>
References: <443471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443471/commits/f49c602fc3b2e17df012260524fc0e00cde6eb40
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lief/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lief/package.nix b/pkgs/by-name/li/lief/package.nix
index c01e98410526..dbee168fa05a 100644
--- a/pkgs/by-name/li/lief/package.nix
+++ b/pkgs/by-name/li/lief/package.nix
@@ -17,13 +17,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "lief";
-  version = "0.16.6";
+  version = "0.17.0";
 
   src = fetchFromGitHub {
     owner = "lief-project";
     repo = "LIEF";
     tag = finalAttrs.version;
-    hash = "sha256-SvwFyhIBuG0u5rE7+1OaO7VZu4/X4jVI6oFOm5+yCd8=";
+    hash = "sha256-icwRW9iY/MiG/x3VHqRfAU2Yk4q2hXLJsfN5Lwx37gw=";
   };
 
   outputs = [
