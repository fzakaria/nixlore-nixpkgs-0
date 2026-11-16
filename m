From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] augustus-go: 0.14.37 -> 0.14.38
Date: Mon, 16 Nov 2026 13:52:57 +0000
Message-ID: <589028.patch.2b3d767765c1@nixpkgs.nixlore.dev>
In-Reply-To: <589028@nixpkgs.nixlore.dev>
References: <589028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589028/commits/2b3d767765c14ceef41c4a1467fd0ca7a3398b92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/augustus-go/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/augustus-go/package.nix b/pkgs/by-name/au/augustus-go/package.nix
index c6f5736136d1..842a0fd3d7f8 100644
--- a/pkgs/by-name/au/augustus-go/package.nix
+++ b/pkgs/by-name/au/augustus-go/package.nix
@@ -7,13 +7,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "augustus-go";
-  version = "0.14.37";
+  version = "0.14.38";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "augustus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Q9z/pXT3SktdcAkcmDAL4mc8yyX0bLKfMUIV9gXlfcs=";
+    hash = "sha256-OqPyeCXM980ZwF7pSmyAkWbq9yWO3VnOEJ+FKwTS7Yk=";
   };
 
   vendorHash = "sha256-QjO2nzqmE+P20kRea+mHEHTtt6anRdAo8R4go6Kawfc=";
