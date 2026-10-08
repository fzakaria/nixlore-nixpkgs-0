From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.liceneses: sync with spdx 3.29.0
Date: Thu, 08 Oct 2026 17:24:19 +0000
Message-ID: <571803.patch.5d075dc43656@nixpkgs.nixlore.dev>
In-Reply-To: <571803@nixpkgs.nixlore.dev>
References: <571803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571803/commits/5d075dc43656f4ba98308d203559af7ca1fb4587
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add spdxIds of licenses that where newly added to spdx
---
 lib/licenses/licenses.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 8bb82110a372..d46a6f6cd5fd 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -251,14 +251,13 @@ lib.mapAttrs mkLicense (
     };
 
     bsdAskToEndorse = {
-      #spdxId = "BSD-ask-to-endorse"; # Accepted to SPDX waiting on next SPDX release
+      spdxId = "BSD-ask-to-endorse";
       fullName = "BSD - ask to endorse";
-      url = "https://github.com/sudo-project/sudo/blob/c1307ea9ff340ce0538779f8e456501461fc44b7/plugins/sudoers/redblack.c#L24-L43";
     };
 
     bsdAxisNoDisclaimerUnmodified = {
-      fullName = "BSD-Axis without Warranty Disclaimer with Unmodified requirement";
-      url = "https://scancode-licensedb.aboutcode.org/bsd-no-disclaimer-unmodified.html";
+      spdxId = "BSD-Source-Code-no-disclaimer";
+      fullName = "BSD Source Code Attribution - no disclaimer";
     };
 
     bsdOriginal = {
@@ -376,8 +375,7 @@ lib.mapAttrs mkLicense (
     };
 
     cc-by-nc-30-igo = {
-      # Currently does not have a spdxID will get one in the future https://github.com/spdx/license-list-XML/issues/2845
-      # spdxId = "CC-BY-NC-3.0-IGO";
+      spdxId = "CC-BY-NC-3.0-IGO";
       fullName = "Creative Commons Attribution Non Commercial 3.0 IGO";
       free = false;
     };
@@ -929,8 +927,8 @@ lib.mapAttrs mkLicense (
     };
 
     hl3 = {
+      spdxId = "Hippocratic-3.0-core";
       fullName = "Hippocratic License v3.0";
-      url = "https://firstdonoharm.dev/version/3/0/core.txt";
       free = false;
       redistributable = true;
     };
