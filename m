From: "Sinjin2300" <root@sinjin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Updated version field from older package.
Date: Tue, 16 Dec 2025 02:21:00 +0000
Message-ID: <471222.patch.a6a39684cad2@nixpkgs.nixlore.dev>
In-Reply-To: <471222@nixpkgs.nixlore.dev>
References: <471222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471222/commits/a6a39684cad2cc0b3cea6e674a995e7c4f73d6ba
X-GitHub-Login: Sinjin2300
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bincrypter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bincrypter/package.nix b/pkgs/by-name/bi/bincrypter/package.nix
index c5eae64d1c57..692faae9af87 100644
--- a/pkgs/by-name/bi/bincrypter/package.nix
+++ b/pkgs/by-name/bi/bincrypter/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation {
   pname = "bincrypter";
-  version = "1.1";
+  version = "1.3";
 
   src = fetchFromGitHub {
     owner = "hackerschoice";
