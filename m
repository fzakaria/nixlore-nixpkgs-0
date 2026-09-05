From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bstring: 1.1.0 -> 1.1.1
Date: Sat, 05 Sep 2026 00:31:37 +0000
Message-ID: <560058.patch.2ecd4b8d884a@nixpkgs.nixlore.dev>
In-Reply-To: <560058@nixpkgs.nixlore.dev>
References: <560058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560058/commits/2ecd4b8d884abba4ca750e9006cd56fce6315e98
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bs/bstring/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bs/bstring/package.nix b/pkgs/by-name/bs/bstring/package.nix
index 5a12b27fe548..ddd0262b393f 100644
--- a/pkgs/by-name/bs/bstring/package.nix
+++ b/pkgs/by-name/bs/bstring/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bstring";
-  version = "1.1.0";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "msteinert";
     repo = "bstring";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zmBymVdfm1uKTg6quWIf0tdec98SuLHEA7q3q34XJtc=";
+    hash = "sha256-yHV/MYSEuQa2A6D5GpttssEaCpDo6rQu4BXnB3o3Xfk=";
   };
 
   nativeBuildInputs = [
