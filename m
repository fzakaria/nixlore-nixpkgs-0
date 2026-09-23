From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {palemoon-bin,palemoon-gtk2-bin}: Remove OPNA2608 from meta.maintainers, add known vulnerabilities
Date: Wed, 23 Sep 2026 19:19:59 +0000
Message-ID: <566296.patch.d9fe263f6c0e@nixpkgs.nixlore.dev>
In-Reply-To: <566296@nixpkgs.nixlore.dev>
References: <566296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566296/commits/d9fe263f6c0e5619a543d1323d2d6ba6a797b8b0
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not up-to-date, I no longer feel comfortable maintaining this, and the package is being dropped on master due to GTK2 removal.

Not-cherry-picked-because: Package is being dropped on master instead
---
 pkgs/by-name/pa/palemoon-bin/package.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/palemoon-bin/package.nix b/pkgs/by-name/pa/palemoon-bin/package.nix
index 181ba7f2bc08..d0e60ec5c746 100644
--- a/pkgs/by-name/pa/palemoon-bin/package.nix
+++ b/pkgs/by-name/pa/palemoon-bin/package.nix
@@ -225,10 +225,25 @@ stdenv.mkDerivation (finalAttrs: {
         # TODO free, redistributable? Has strict limitations on what modifications may be done & shipped by packagers
       }
     ];
-    maintainers = with lib.maintainers; [ OPNA2608 ];
+    maintainers = [ ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     mainProgram = "palemoon";
     platforms = [ "x86_64-linux" ];
     hydraPlatforms = [ ];
+    knownVulnerabilities = [
+      "CVE-2026-74943"
+      "CVE-2026-74945"
+      "CVE-2026-74964"
+      "CVE-2026-74969"
+      "CVE-2026-74971"
+      "CVE-2026-74977"
+      "CVE-2026-74982"
+      "CVE-2026-92012"
+      "CVE-2026-92016"
+      "CVE-2026-92030"
+      "CVE-2026-92044"
+      "CVE-2026-92049"
+      "\"several others [security issues] that did not have a CVE designation at the time of evaluation\""
+    ];
   };
 })
