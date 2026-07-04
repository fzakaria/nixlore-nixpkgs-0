From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tellico: 4.2 -> 4.2.1
Date: Sat, 04 Jul 2026 00:49:46 +0000
Message-ID: <538281.patch.680beacb5216@nixpkgs.nixlore.dev>
In-Reply-To: <538281@nixpkgs.nixlore.dev>
References: <538281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538281/commits/680beacb5216656c90222af587979611a72924d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tellico/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/tellico/package.nix b/pkgs/by-name/te/tellico/package.nix
index 65e9d50eb909..b74e227721e1 100644
--- a/pkgs/by-name/te/tellico/package.nix
+++ b/pkgs/by-name/te/tellico/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tellico";
-  version = "4.2";
+  version = "4.2.1";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "office";
     repo = "tellico";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4bwx5zWJT8jD+kRshHKROx8hc+zuysGTd0HOwU7Ena0=";
+    hash = "sha256-CVZ3iicTMjg/uRQj09aB+215gucs/gwJW89BcIlBeto=";
   };
 
   nativeBuildInputs = [
