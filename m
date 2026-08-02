From: "laurenpyne" <lauren.pyne@proton.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lycheeslicer: add x-scheme-handler MIME type
Date: Sun, 02 Aug 2026 07:47:05 +0000
Message-ID: <548348.patch.a608b40d7032@nixpkgs.nixlore.dev>
In-Reply-To: <548348@nixpkgs.nixlore.dev>
References: <548348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548348/commits/a608b40d70324edd69825f30f3149bd87bc550ba
X-GitHub-Login: LaurenPyne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/lycheeslicer/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ly/lycheeslicer/package.nix b/pkgs/by-name/ly/lycheeslicer/package.nix
index bf7e3e864f0b..604d094be37c 100644
--- a/pkgs/by-name/ly/lycheeslicer/package.nix
+++ b/pkgs/by-name/ly/lycheeslicer/package.nix
@@ -24,7 +24,10 @@ let
     noDisplay = false;
     exec = "lycheeslicer";
     terminal = false;
-    mimeTypes = [ "model/stl" ];
+    mimeTypes = [
+      "model/stl"
+      "x-scheme-handler/lycheeslicer"
+    ];
     categories = [ "Graphics" ];
     keywords = [
       "STL"
