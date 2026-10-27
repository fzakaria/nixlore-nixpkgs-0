From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libtiff: enable strictDeps
Date: Tue, 27 Oct 2026 12:00:16 +0000
Message-ID: <579633.patch.00e36d63181d@nixpkgs.nixlore.dev>
In-Reply-To: <579633@nixpkgs.nixlore.dev>
References: <579633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579633/commits/00e36d63181dd8a7adbde63fb51564a724d4afb7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtiff/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libtiff/package.nix b/pkgs/by-name/li/libtiff/package.nix
index eb0aa4320537..e1591a9e3c16 100644
--- a/pkgs/by-name/li/libtiff/package.nix
+++ b/pkgs/by-name/li/libtiff/package.nix
@@ -96,6 +96,8 @@ stdenv.mkDerivation (finalAttrs: {
     lerc
   ];
 
+  strictDeps = true;
+
   cmakeFlags = [
     "-DCMAKE_FIND_PACKAGE_PREFER_CONFIG=ON"
   ];
