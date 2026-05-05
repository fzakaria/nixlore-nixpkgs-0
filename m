From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librime-lua: 0-unstable-2026-04-26 -> 0-unstable-2026-05-02
Date: Tue, 05 May 2026 11:41:08 +0000
Message-ID: <516827.patch.16f0fee932fc@nixpkgs.nixlore.dev>
In-Reply-To: <516827@nixpkgs.nixlore.dev>
References: <516827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516827/commits/16f0fee932fc06f64dcac69df13d5ae1d14b9653
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librime-lua/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librime-lua/package.nix b/pkgs/by-name/li/librime-lua/package.nix
index 533bd91c8217..f4efe5380abb 100644
--- a/pkgs/by-name/li/librime-lua/package.nix
+++ b/pkgs/by-name/li/librime-lua/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "librime-lua";
-  version = "0-unstable-2026-04-26";
+  version = "0-unstable-2026-05-02";
 
   src = fetchFromGitHub {
     owner = "hchunhui";
     repo = "librime-lua";
-    rev = "ef17b1f5e0c3f430d6039309d8ebd27bb26bc671";
-    hash = "sha256-kuNvJUiAlt+78U5ZqRbets2M/mrsVaECYxVFZRW/R40=";
+    rev = "ec52e48ea18f11af37717a01c337f853215cf70b";
+    hash = "sha256-ipqsYAqlt29dZlgynziCC4rHFDbXsD64KPkhXQiz8/w=";
   };
 
   propagatedBuildInputs = [ lua ];
