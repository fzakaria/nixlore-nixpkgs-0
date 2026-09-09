From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyroscope: 2.3.0 -> 2.3.1
Date: Wed, 09 Sep 2026 13:53:48 +0000
Message-ID: <561615.patch.3384f76782ba@nixpkgs.nixlore.dev>
In-Reply-To: <561615@nixpkgs.nixlore.dev>
References: <561615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561615/commits/3384f76782bada38ccc2c9263f1c6abbda93fce1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyroscope/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/py/pyroscope/package.nix b/pkgs/by-name/py/pyroscope/package.nix
index bfa68774ab6e..9baa7857e015 100644
--- a/pkgs/by-name/py/pyroscope/package.nix
+++ b/pkgs/by-name/py/pyroscope/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "pyroscope";
-  version = "2.3.0";
+  version = "2.3.1";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "pyroscope";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-q7TvjJukVDqmvKHzOGSojJUlnbwqTRYRnRC5CprHEPE=";
+    hash = "sha256-kKqIe+3q+qHcgKhEXtVxLLIE822G5ryFW7SD0pEWznY=";
   };
 
-  vendorHash = "sha256-3gcBa6AZuavECTpZeDzVWvQAbaBeAcSTpz2UvpSDdo8=";
+  vendorHash = "sha256-KBdVCQZA2mDynpsWBzF06MMHb0rX++mXpFTHW0SFN9U=";
   proxyVendor = true;
 
   subPackages = [
