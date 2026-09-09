From: "preprocessor" <5649544+preprocessor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jabcode: fix version
Date: Wed, 09 Sep 2026 16:23:25 +0000
Message-ID: <561654.patch.498f78b570a4@nixpkgs.nixlore.dev>
In-Reply-To: <561654@nixpkgs.nixlore.dev>
References: <561654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561654/commits/498f78b570a48e1bd812c710450db3e420699931
X-GitHub-Login: preprocessor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jabcode/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ja/jabcode/package.nix b/pkgs/by-name/ja/jabcode/package.nix
index 5f5188982d76..ede827fbcc3a 100644
--- a/pkgs/by-name/ja/jabcode/package.nix
+++ b/pkgs/by-name/ja/jabcode/package.nix
@@ -17,7 +17,7 @@ let
 in
 stdenv.mkDerivation {
   pname = "jabcode-${subproject}";
-  version = "unstable-2022-06-17";
+  version = "0-unstable-2022-06-17";
   src = fetchFromGitHub {
     repo = "jabcode";
     owner = "jabcode";
