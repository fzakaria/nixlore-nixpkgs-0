From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bbin: 0.2.4 -> 0.2.5
Date: Sun, 21 Dec 2025 19:00:29 +0000
Message-ID: <473057.patch.4239ebe3c93e@nixpkgs.nixlore.dev>
In-Reply-To: <473057@nixpkgs.nixlore.dev>
References: <473057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473057/commits/4239ebe3c93e0b4628c107982024b617c7fc571b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bb/bbin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bb/bbin/package.nix b/pkgs/by-name/bb/bbin/package.nix
index d6e27221071f..43e1e578a31d 100644
--- a/pkgs/by-name/bb/bbin/package.nix
+++ b/pkgs/by-name/bb/bbin/package.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "bbin";
-  version = "0.2.4";
+  version = "0.2.5";
 
   src = fetchFromGitHub {
     owner = "babashka";
     repo = "bbin";
     rev = "v${version}";
-    sha256 = "sha256-26uZqHSLi+qnilyPWt/2mCr1wyu1flxNd+jq9zbumrg=";
+    sha256 = "sha256-kkW95GKQIoWTlAhZ+MKQMmZ1MfYgYbp6gn9RHSrIpYs=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
