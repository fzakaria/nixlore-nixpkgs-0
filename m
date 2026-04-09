From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wiredtiger: 11.3.1 -> wt-18174-splice-profiled-baseline
Date: Thu, 09 Apr 2026 01:03:40 +0000
Message-ID: <508146.patch.d5153801267a@nixpkgs.nixlore.dev>
In-Reply-To: <508146@nixpkgs.nixlore.dev>
References: <508146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508146/commits/d5153801267a3779be7513a19813865ced17d82a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wiredtiger/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wiredtiger/package.nix b/pkgs/by-name/wi/wiredtiger/package.nix
index def3c54cbb56..a495c0284fd0 100644
--- a/pkgs/by-name/wi/wiredtiger/package.nix
+++ b/pkgs/by-name/wi/wiredtiger/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wiredtiger";
-  version = "11.3.1";
+  version = "wt-18174-splice-profiled-baseline";
 
   src = fetchFromGitHub {
     repo = "wiredtiger";
     owner = "wiredtiger";
     tag = finalAttrs.version;
-    hash = "sha256-K5cZZTvZaWR6gVXF+mHNh7nHxMqi9XaEpB2qsd/pay8=";
+    hash = "sha256-FA9Gaxsvuyb2dKrQYmogQae7jGFhloMnvv4BF0krEZg=";
   };
 
   nativeBuildInputs = [
