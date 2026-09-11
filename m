From: "jbgcarnes" <126169291+jbgcarnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lycheeslicer: add mimeType to lycheeslicer desktop item
Date: Fri, 11 Sep 2026 18:07:14 +0000
Message-ID: <562358.patch.cd643e3ecc7e@nixpkgs.nixlore.dev>
In-Reply-To: <562358@nixpkgs.nixlore.dev>
References: <562358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562358/commits/cd643e3ecc7eb4b43fead4bebc0eb59656eb9b27
X-GitHub-Login: jbgcarnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/lycheeslicer/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ly/lycheeslicer/package.nix b/pkgs/by-name/ly/lycheeslicer/package.nix
index fcd0a71876a8..a4dd7bc86188 100644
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
