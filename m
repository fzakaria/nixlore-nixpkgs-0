From: "joyfulcat" <121145249+joyfulcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] Update pkgs/applications/networking/browsers/waterfox/default.nix
Date: Thu, 02 Oct 2025 23:43:30 +0000
Message-ID: <448095.patch.e1a273343446@nixpkgs.nixlore.dev>
In-Reply-To: <448095@nixpkgs.nixlore.dev>
References: <448095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448095/commits/e1a2733434461da5970b9b91aaf9328a61c9f37c
X-GitHub-Login: cmdorexe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 .../applications/networking/browsers/waterfox/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/browsers/waterfox/default.nix b/pkgs/applications/networking/browsers/waterfox/default.nix
index 08507e1ce1c4..9e59a4231543 100644
--- a/pkgs/applications/networking/browsers/waterfox/default.nix
+++ b/pkgs/applications/networking/browsers/waterfox/default.nix
@@ -207,11 +207,11 @@ stdenv.mkDerivation rec {
     )
   '';
 
-  meta = with lib; {
-    description = "A privacy-focused, multi-platform web browser";
+  meta =  {
+    description = "Privacy-focused, multi-platform web browser";
     homepage = "https://www.waterfox.net/";
-    license = licenses.mpl20;
+    license = lib.licenses.mpl20;
     platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ joyfulcat ];
+    maintainers = with lib.maintainers; [ joyfulcat ];
   };
 }
