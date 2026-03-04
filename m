From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] evilwm: use https for sources
Date: Wed, 04 Mar 2026 13:14:56 +0000
Message-ID: <496560.patch.cec98ab09de5@nixpkgs.nixlore.dev>
In-Reply-To: <496560@nixpkgs.nixlore.dev>
References: <496560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496560/commits/cec98ab09de5e3952fd10c4d005a4d7614f3b792
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/applications/window-managers/evilwm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/evilwm/default.nix b/pkgs/applications/window-managers/evilwm/default.nix
index 29ed99b732cf..832f7306bb6e 100644
--- a/pkgs/applications/window-managers/evilwm/default.nix
+++ b/pkgs/applications/window-managers/evilwm/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   version = "1.4.3";
 
   src = fetchurl {
-    url = "http://www.6809.org.uk/evilwm/evilwm-${version}.tar.gz";
+    url = "https://www.6809.org.uk/evilwm/evilwm-${version}.tar.gz";
     sha256 = "sha256-1ZRbILEskdskEvrA29o/ucPsjeu44bEJg4mSsrG75dQ=";
   };
 
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     license = {
       shortName = "evilwm";
       fullName = "Custom, inherited from aewm and 9wm";
-      url = "http://www.6809.org.uk/evilwm/";
+      url = "https://www.6809.org.uk/evilwm/";
       free = true;
     }; # like BSD/MIT, but Share-Alike'y; See README.
     maintainers = [ ];
