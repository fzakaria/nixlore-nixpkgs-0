From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xqilla: enable parallel building
Date: Fri, 22 May 2026 13:16:13 +0000
Message-ID: <523028.patch.ebc165237166@nixpkgs.nixlore.dev>
In-Reply-To: <523028@nixpkgs.nixlore.dev>
References: <523028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523028/commits/ebc165237166e4f23e47a3539678b2b5a6d99ead
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/by-name/xq/xqilla/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xq/xqilla/package.nix b/pkgs/by-name/xq/xqilla/package.nix
index dabfcd32d2ed..15df00cf7510 100644
--- a/pkgs/by-name/xq/xqilla/package.nix
+++ b/pkgs/by-name/xq/xqilla/package.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
     "CXXFLAGS=-std=c++14"
   ];
 
+  enableParallelBuilding = true;
+
   buildInputs = [
     xercesc
   ];
