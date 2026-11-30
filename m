From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] panvimdoc: 6.1.0 -> 6.2.0
Date: Mon, 30 Nov 2026 19:23:27 +0000
Message-ID: <595745.patch.80e1a48d30ea@nixpkgs.nixlore.dev>
In-Reply-To: <595745@nixpkgs.nixlore.dev>
References: <595745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595745/commits/80e1a48d30ea4143da8ccc6d8872d469cbf77f14
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/panvimdoc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/panvimdoc/package.nix b/pkgs/by-name/pa/panvimdoc/package.nix
index ab77358579e2..0d0a503dc9da 100644
--- a/pkgs/by-name/pa/panvimdoc/package.nix
+++ b/pkgs/by-name/pa/panvimdoc/package.nix
@@ -11,13 +11,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "panvimdoc";
-  version = "6.1.0";
+  version = "6.2.0";
 
   src = fetchFromGitHub {
     owner = "kdheepak";
     repo = "panvimdoc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fr7OEeVNhxbNAMJYlyhMnle+HPPPv7HVRWMadkyi4z4=";
+    hash = "sha256-/wKbEEaCZQcDXIksd3VWXhkyk1+XrJPTDJLgjPZ/sFw=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
