From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] regclient: 0.11.3 -> 0.11.4
Date: Mon, 11 May 2026 19:28:31 +0000
Message-ID: <519127.patch.69de406ec443@nixpkgs.nixlore.dev>
In-Reply-To: <519127@nixpkgs.nixlore.dev>
References: <519127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519127/commits/69de406ec44339d17f433d81b826fa8e3322c33d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/regclient/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/regclient/package.nix b/pkgs/by-name/re/regclient/package.nix
index d6a723d56863..ff6aca115831 100644
--- a/pkgs/by-name/re/regclient/package.nix
+++ b/pkgs/by-name/re/regclient/package.nix
@@ -18,16 +18,16 @@ in
 
 buildGoModule rec {
   pname = "regclient";
-  version = "0.11.3";
+  version = "0.11.4";
   tag = "v${version}";
 
   src = fetchFromGitHub {
     owner = "regclient";
     repo = "regclient";
     rev = tag;
-    sha256 = "sha256-/gKvjyFOzyTsgMuqCqZaWl2yun7f+eboQ0iLuXHh4lI=";
+    sha256 = "sha256-3Y6jpFWpAinsppy8ydA3UFHasLPfqEqKFgyo865uhg4=";
   };
-  vendorHash = "sha256-P9ayAWvQY4WgmFTWzk2ZLQ5uwMvIsSfL73C99ROmze8=";
+  vendorHash = "sha256-4uQaWd2fYCeiEBwFl5dJTqSNCgekffEg8oP6NRuUrFQ=";
 
   outputs = [ "out" ] ++ bins;
 
