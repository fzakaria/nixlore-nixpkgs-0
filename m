From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ale: 1.3.0 -> 2.0.0
Date: Wed, 02 Dec 2026 16:14:25 +0000
Message-ID: <596693.patch.14172beac558@nixpkgs.nixlore.dev>
In-Reply-To: <596693@nixpkgs.nixlore.dev>
References: <596693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596693/commits/14172beac558e889c86b11a70e0d3e4b6553eeb8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/ale/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/al/ale/package.nix b/pkgs/by-name/al/ale/package.nix
index 923df5b5922f..fa171c5b559c 100644
--- a/pkgs/by-name/al/ale/package.nix
+++ b/pkgs/by-name/al/ale/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ale";
-  version = "1.3.0";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "DOI-USGS";
     repo = "ale";
     tag = finalAttrs.version;
-    hash = "sha256-XoBTwTwRex8UuKfe/09FlG1zEO8dzM6yN4TJd0PPr80=";
+    hash = "sha256-YbOrsAjoOpUkSCctY5z3CYLPxOxuvngTF7VwMFpAAmE=";
   };
 
   __structuredAttrs = true;
@@ -27,16 +27,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Both merged after 1.3.0; drop with the next release.
   patches = [
-    (fetchpatch {
-      url = "https://github.com/DOI-USGS/ale/commit/cec74858266c3057e2c1bcd99d6324a581c26d95.patch";
-      excludes = [ "CHANGELOG.md" ];
-      hash = "sha256-FRsHXzrWfpxiXtvxfNbRb6JsskbjqvWyr7iN15JH/W0=";
-    })
-    (fetchpatch {
-      url = "https://github.com/DOI-USGS/ale/commit/f4ee48bdb7598eadc8f50e05203eac6e0ae8fa9d.patch";
-      excludes = [ "CHANGELOG.md" ];
-      hash = "sha256-0A4Bbbt+KxYBTqcAIUMv6zoayuqzlV6jwGgkaYgV4kc=";
-    })
   ];
 
   postPatch = ''
