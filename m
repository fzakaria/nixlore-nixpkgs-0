From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lr: 2.0 -> 2.0.1
Date: Fri, 12 Sep 2025 08:45:49 +0000
Message-ID: <442305.patch.dbb648253e3a@nixpkgs.nixlore.dev>
In-Reply-To: <442305@nixpkgs.nixlore.dev>
References: <442305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442305/commits/dbb648253e3a675d7f2a90a59061de8b33287fdc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lr/lr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lr/lr/package.nix b/pkgs/by-name/lr/lr/package.nix
index 13961bb88cf8..a2e8e0cd2bda 100644
--- a/pkgs/by-name/lr/lr/package.nix
+++ b/pkgs/by-name/lr/lr/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "lr";
-  version = "2.0";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "chneukirchen";
     repo = "lr";
     rev = "v${version}";
-    sha256 = "sha256-riKXHcpVb5qe9UOEAAZ8+kjSylYRKRrdiwAB43Y4aRY=";
+    sha256 = "sha256-zpHThIB1FS45RriE214SM9ZQJ1HyuBkBi/+PTeJjEFc=";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
