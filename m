From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] ovn: enable tests
Date: Fri, 12 Sep 2025 02:25:54 +0000
Message-ID: <442257.patch.2bc7f0fd88f4@nixpkgs.nixlore.dev>
In-Reply-To: <442257@nixpkgs.nixlore.dev>
References: <442257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442257/commits/2bc7f0fd88f4f518159e53639ec1c6b48abcaebe
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/ovn/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ov/ovn/package.nix b/pkgs/by-name/ov/ovn/package.nix
index f5ccc3485ba9..effc66eb89cf 100644
--- a/pkgs/by-name/ov/ovn/package.nix
+++ b/pkgs/by-name/ov/ovn/package.nix
@@ -65,8 +65,7 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  # disable tests due to networking issues and because individual tests can't be skipped easily
-  doCheck = false;
+  doCheck = true;
 
   nativeCheckInputs = [
     gnused
