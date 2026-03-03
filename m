From: "claes" <claes@holmerson.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ytcast: 1.4.0 -> 1.4.1
Date: Tue, 03 Mar 2026 21:29:04 +0000
Message-ID: <496345.patch.3292d4048fc3@nixpkgs.nixlore.dev>
In-Reply-To: <496345@nixpkgs.nixlore.dev>
References: <496345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496345/commits/3292d4048fc3c317424aa2134472279bad7c5ba0
X-GitHub-Login: claes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/ytcast/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yt/ytcast/package.nix b/pkgs/by-name/yt/ytcast/package.nix
index 73e48b1e6545..cecbe2053707 100644
--- a/pkgs/by-name/yt/ytcast/package.nix
+++ b/pkgs/by-name/yt/ytcast/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "ytcast";
-  version = "1.4.0";
+  version = "1.4.1";
 
   src = fetchFromGitHub {
     owner = "MarcoLucidi01";
     repo = "ytcast";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-iy9+MgXwP4ALz4NHJyn2ghC5boR53H3ioB2+7tcJunE=";
+    sha256 = "sha256-qFKqyBaG3+IltuJ/UDeWxlBy1NqXRZ0ENGiQoTOrWI0=";
   };
 
   vendorHash = null;
@@ -22,7 +22,10 @@ buildGoModule (finalAttrs: {
     description = "Tool to cast YouTube videos from the command-line";
     homepage = "https://github.com/MarcoLucidi01/ytcast";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ waelwindows ];
+    maintainers = with lib.maintainers; [
+      waelwindows
+      claes
+    ];
     mainProgram = "ytcast";
   };
 })
