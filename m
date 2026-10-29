From: "Vadym-Valdis Yudaiev" <judaew@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hunspellDicts.uk-ua: 6.5.3 -> 6.8.6
Date: Thu, 29 Oct 2026 19:31:15 +0000
Message-ID: <580645.patch.6f05e7b98a36@nixpkgs.nixlore.dev>
In-Reply-To: <580645@nixpkgs.nixlore.dev>
References: <580645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580645/commits/6f05e7b98a366ccaae4abdf713426934898b830b
X-GitHub-Login: judaew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hunspell/dictionaries.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/hunspell/dictionaries.nix b/pkgs/by-name/hu/hunspell/dictionaries.nix
index ad3b94c74207..bd786080ff28 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries.nix
@@ -809,12 +809,12 @@ rec {
   uk_UA = uk-ua;
   uk-ua = mkDict rec {
     pname = "hunspell-dict-uk-ua";
-    version = "6.5.3";
-    _version = "1727974630";
+    version = "6.8.6";
+    _version = "1789839899";
 
     src = fetchurl {
       url = "https://extensions.libreoffice.org/assets/downloads/521/${_version}/dict-uk_UA-${version}.oxt";
-      hash = "sha256-c957WHJqaf/M2QrE2H3aIDAWGoQDnDl0na7sd+kUXNI=";
+      hash = "sha256-V6ACnfsQy4HfRuDe1XpuHfCywOvJBGjkH0vMW5/OEFM=";
     };
 
     dictFileName = "uk_UA";
