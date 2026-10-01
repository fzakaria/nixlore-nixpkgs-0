From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wxmaxima: 26.08.0 -> 26.09.0
Date: Thu, 01 Oct 2026 12:48:59 +0000
Message-ID: <569021.patch.fd0b027ceae0@nixpkgs.nixlore.dev>
In-Reply-To: <569021@nixpkgs.nixlore.dev>
References: <569021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569021/commits/fd0b027ceae09e0e2fec3173cc851de775efced8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wx/wxmaxima/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wx/wxmaxima/package.nix b/pkgs/by-name/wx/wxmaxima/package.nix
index 1dbd9bb8c58d..7778d258c6a1 100644
--- a/pkgs/by-name/wx/wxmaxima/package.nix
+++ b/pkgs/by-name/wx/wxmaxima/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wxmaxima";
-  version = "26.08.0";
+  version = "26.09.0";
 
   src = fetchFromGitHub {
     owner = "wxMaxima-developers";
     repo = "wxmaxima";
     rev = "Version-${finalAttrs.version}";
-    hash = "sha256-bqKptXKYE4ny7EPTMtfoszX1mSm5ADciNdl43UXNP5c=";
+    hash = "sha256-H73xRePsOAtkg1OTNTTNBySxV3a/IkuMH1MOHBW1YlQ=";
   };
 
   buildInputs = [
