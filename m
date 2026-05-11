From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dmarc-metrics-exporter: 1.3.0 -> 1.3.1
Date: Mon, 11 May 2026 08:31:47 +0000
Message-ID: <518970.patch.a34aeadf5753@nixpkgs.nixlore.dev>
In-Reply-To: <518970@nixpkgs.nixlore.dev>
References: <518970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518970/commits/a34aeadf57539dbf20bc77cb60334fe54535946b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmarc-metrics-exporter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dm/dmarc-metrics-exporter/package.nix b/pkgs/by-name/dm/dmarc-metrics-exporter/package.nix
index 9cbc3a415380..fa9419037b81 100644
--- a/pkgs/by-name/dm/dmarc-metrics-exporter/package.nix
+++ b/pkgs/by-name/dm/dmarc-metrics-exporter/package.nix
@@ -12,7 +12,7 @@ in
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "dmarc-metrics-exporter";
-  version = "1.3.0";
+  version = "1.3.1";
 
   pyproject = true;
 
@@ -20,7 +20,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     owner = "jgosmann";
     repo = "dmarc-metrics-exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-B2a/F0Ebz6zpe4apVRl7+lX0IS099EmuWOatW2HZdVM=";
+    hash = "sha256-Mp4gQi+cLAoVKVSmGbgruPYPVJV6vxwzVOnx+CZhxS8=";
   };
 
   pythonRelaxDeps = true;
