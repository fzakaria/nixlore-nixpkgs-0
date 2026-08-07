From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] osx-cpu-temp: fix version date
Date: Fri, 07 Aug 2026 01:26:06 +0000
Message-ID: <550063.patch.d804c3a05763@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/d804c3a05763887a16758a62bbd6be2aabc25acc
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lavoiesl/osx-cpu-temp/commit/6ec951be449badcb7fb84676bbc2c521e600e844 was made at 2019-05-17
---
 pkgs/by-name/os/osx-cpu-temp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/os/osx-cpu-temp/package.nix b/pkgs/by-name/os/osx-cpu-temp/package.nix
index abc925244af4..9f42ad341600 100644
--- a/pkgs/by-name/os/osx-cpu-temp/package.nix
+++ b/pkgs/by-name/os/osx-cpu-temp/package.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation {
   pname = "osx-cpu-temp";
-  version = "unstable-2020-12-04";
+  version = "unstable-2019-05-17";
 
   src = fetchFromGitHub {
     name = "osx-cpu-temp-source";
