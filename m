From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.urlobject: fix homepage url
Date: Sat, 19 Sep 2026 13:34:56 +0000
Message-ID: <564924.patch.da3c9dad570e@nixpkgs.nixlore.dev>
In-Reply-To: <564924@nixpkgs.nixlore.dev>
References: <564924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564924/commits/da3c9dad570e1bd526699c89f4d454f9247b585a
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub stopped redirecting GitHub Pages at github.com domain: https://github.blog/changelog/2021-01-29-github-pages-will-stop-redirecting-pages-sites-from-github-com-after-april-15-2021/
---
 pkgs/development/python-modules/urlobject/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/urlobject/default.nix b/pkgs/development/python-modules/urlobject/default.nix
index 5c0a1371c101..692bfb030be3 100644
--- a/pkgs/development/python-modules/urlobject/default.nix
+++ b/pkgs/development/python-modules/urlobject/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python library for manipulating URLs (and some URIs) in a more natural way";
-    homepage = "http://zacharyvoase.github.com/urlobject";
+    homepage = "https://zacharyvoase.github.io/urlobject/";
     license = lib.licenses.unlicense;
     maintainers = with lib.maintainers; [ getchoo ];
   };
