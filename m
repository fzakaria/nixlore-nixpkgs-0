From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vertcoin: move env variable into env for structuredAttrs
Date: Fri, 05 Jun 2026 10:35:25 +0000
Message-ID: <528341.patch.12df3af7e696@nixpkgs.nixlore.dev>
In-Reply-To: <528341@nixpkgs.nixlore.dev>
References: <528341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528341/commits/12df3af7e696e671fe449be93e76779cbb84a385
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vertcoin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/vertcoin/package.nix b/pkgs/by-name/ve/vertcoin/package.nix
index 11356ba59ac7..84fe42d555e3 100644
--- a/pkgs/by-name/ve/vertcoin/package.nix
+++ b/pkgs/by-name/ve/vertcoin/package.nix
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  CXXFLAGS = "-Wno-error -std=c++17";
+  env.CXXFLAGS = "-Wno-error -std=c++17";
 
   configureFlags = [
     "--with-boost=${boost.dev}"
