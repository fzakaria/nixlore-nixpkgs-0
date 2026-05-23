From: "relyay" <relya@lunars.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goland: switch to download-cdn.jetbrains.com
Date: Sat, 23 May 2026 12:30:21 +0000
Message-ID: <523342.patch.98a5f4b81325@nixpkgs.nixlore.dev>
In-Reply-To: <523342@nixpkgs.nixlore.dev>
References: <523342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523342/commits/98a5f4b81325543efbe79616ec15f9897d625a57
X-GitHub-Login: relyay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/ides/goland.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/ides/goland.nix b/pkgs/applications/editors/jetbrains/ides/goland.nix
index 602774a3d921..55d11fa50311 100644
--- a/pkgs/applications/editors/jetbrains/ides/goland.nix
+++ b/pkgs/applications/editors/jetbrains/ides/goland.nix
@@ -12,19 +12,19 @@ let
   # update-script-start: urls
   urls = {
     x86_64-linux = {
-      url = "https://download.jetbrains.com/go/goland-2026.1.1.tar.gz";
+      url = "https://download-cdn.jetbrains.com/go/goland-2026.1.1.tar.gz";
       hash = "sha256-ASzqw8xuRaSAwzoiBsL+6PRyuSvBh43tnF4mEmkur9s=";
     };
     aarch64-linux = {
-      url = "https://download.jetbrains.com/go/goland-2026.1.1-aarch64.tar.gz";
+      url = "https://download-cdn.jetbrains.com/go/goland-2026.1.1-aarch64.tar.gz";
       hash = "sha256-25PADBycdas3n6BWSGOJhuMaLcik5P5AfcEO6mY75js=";
     };
     x86_64-darwin = {
-      url = "https://download.jetbrains.com/go/goland-2026.1.1.dmg";
+      url = "https://download-cdn.jetbrains.com/go/goland-2026.1.1.dmg";
       hash = "sha256-kKr5/7z5gbL0YORDET0y7LgczWLEQ31lqsrHgkxrzQ8=";
     };
     aarch64-darwin = {
-      url = "https://download.jetbrains.com/go/goland-2026.1.1-aarch64.dmg";
+      url = "https://download-cdn.jetbrains.com/go/goland-2026.1.1-aarch64.dmg";
       hash = "sha256-zfdJrXBatvAl3wNMQ3LhF9oOxo1dEyo8wr4lCoFdm9I=";
     };
   };
