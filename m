From: "fe2-Nyxar" <nyxar49@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eclipses.plugins.spotbugs: 3.1.11 -> 4.10.5
Date: Tue, 27 Oct 2026 00:13:12 +0000
Message-ID: <579452.patch.52321b26e607@nixpkgs.nixlore.dev>
In-Reply-To: <579452@nixpkgs.nixlore.dev>
References: <579452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579452/commits/52321b26e607751ed449fc9b748109c9236f2182
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/eclipse/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
index 32e2c1cf9318..2a49ce395876 100644
--- a/pkgs/applications/editors/eclipse/plugins.nix
+++ b/pkgs/applications/editors/eclipse/plugins.nix
@@ -573,12 +573,12 @@ rec {
 
   spotbugs = buildEclipseUpdateSite rec {
     pname = "spotbugs";
-    version = "3.1.11";
+    version = "4.10.5";
 
     src = fetchzip {
       stripRoot = false;
       url = "https://github.com/spotbugs/spotbugs/releases/download/${version}/eclipsePlugin.zip";
-      sha256 = "0aanqwx3gy1arpbkqd846381hiy6272lzwhfjl94x8jhfykpqqbj";
+      hash = "sha256-umDKckw5LUbN8CERoHJtrgT22SuTUCXeimefILGYYRk=";
     };
 
     meta = {
