From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gimagereader-qt: 3.4.4 -> 3.4.5
Date: Fri, 06 Nov 2026 15:57:38 +0000
Message-ID: <584069.patch.83931e11be0b@nixpkgs.nixlore.dev>
In-Reply-To: <584069@nixpkgs.nixlore.dev>
References: <584069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584069/commits/83931e11be0b3b151f72f77337871f16285d3fa5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gimagereader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gimagereader/package.nix b/pkgs/by-name/gi/gimagereader/package.nix
index ec3e460a515b..80ab289fc5f7 100644
--- a/pkgs/by-name/gi/gimagereader/package.nix
+++ b/pkgs/by-name/gi/gimagereader/package.nix
@@ -41,13 +41,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gimagereader";
-  version = "3.4.4";
+  version = "3.4.5";
 
   src = fetchFromGitHub {
     owner = "manisandro";
     repo = "gImageReader";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-wSw7Y+JVFmDfqqUYO+gR76958Ij5BpKJxToVhCbJkME=";
+    sha256 = "sha256-WAJATP7pmOfChizSZNVbiX7vW/mfWg/mf2KWlFu85PY=";
   };
 
   nativeBuildInputs = [
