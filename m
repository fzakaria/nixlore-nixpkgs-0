From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eid-mw: 5.1.23 -> 5.1.24
Date: Fri, 24 Oct 2025 12:48:50 +0000
Message-ID: <455228.patch.88ab46585c17@nixpkgs.nixlore.dev>
In-Reply-To: <455228@nixpkgs.nixlore.dev>
References: <455228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455228/commits/88ab46585c17e640590154885a6b40d3f70852f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eid-mw/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ei/eid-mw/package.nix b/pkgs/by-name/ei/eid-mw/package.nix
index c632cacdd15c..d8067b5fee13 100644
--- a/pkgs/by-name/ei/eid-mw/package.nix
+++ b/pkgs/by-name/ei/eid-mw/package.nix
@@ -23,13 +23,13 @@
 stdenv.mkDerivation rec {
   pname = "eid-mw";
   # NOTE: Don't just blindly update to the latest version/tag. Releases are always for a specific OS.
-  version = "5.1.23";
+  version = "5.1.24";
 
   src = fetchFromGitHub {
     owner = "Fedict";
     repo = "eid-mw";
     rev = "v${version}";
-    hash = "sha256-nZn3LSXn8g0mtorJZjE9nc8vf99buwvW1fdxHOAsIwU=";
+    hash = "sha256-tD1hFw4NQCtWEnPHvIKKpG5FOVDF4mvoSm+/l4wsJYI=";
   };
 
   postPatch = ''
