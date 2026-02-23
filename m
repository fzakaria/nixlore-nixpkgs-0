From: "ZStud" <xavierbuben@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] reef: 0.2.0 -> 0.3.0
Date: Mon, 23 Feb 2026 21:55:32 +0000
Message-ID: <493460.patch.4b9f3007cb7d@nixpkgs.nixlore.dev>
In-Reply-To: <493460@nixpkgs.nixlore.dev>
References: <493460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493460/commits/4b9f3007cb7d42c22f96f88e44cad8a33ac7398d
X-GitHub-Login: ZStud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reef/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/reef/package.nix b/pkgs/by-name/re/reef/package.nix
index dd4254f4557d..21a672274863 100644
--- a/pkgs/by-name/re/reef/package.nix
+++ b/pkgs/by-name/re/reef/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "reef";
-  version = "0.2.0";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "ZStud";
     repo = "reef";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FP7cnqYIICb4JCYk9ytvSp4yxW+xW2SUVqhELdTGLZQ=";
+    hash = lib.fakeHash;
   };
 
-  cargoHash = "sha256-UmazwJqsWXQK3bniDLyNCLXHrgrF3iHRPugOAkRzhv8=";
+  cargoHash = lib.fakeHash;
 
   postInstall = ''
     install -Dm644 fish/functions/*.fish -t $out/share/fish/vendor_functions.d/
