From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dprint-plugins.dprint-plugin-markdown: 0.19.0 -> 0.20.0
Date: Fri, 17 Oct 2025 06:22:03 +0000
Message-ID: <452836.patch.84925122c204@nixpkgs.nixlore.dev>
In-Reply-To: <452836@nixpkgs.nixlore.dev>
References: <452836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452836/commits/84925122c2046d8cb5b8a57d21bf7dea874a8e79
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c456834b28190337fc24073f728cb98cf28dc21c)
---
 pkgs/by-name/dp/dprint/plugins/dprint-plugin-markdown.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-markdown.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-markdown.nix
index e1ff4f1e365c..6cacf56dd4bf 100644
--- a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-markdown.nix
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-markdown.nix
@@ -1,7 +1,7 @@
 { mkDprintPlugin }:
 mkDprintPlugin {
-  description = "Markdown code formatter.";
-  hash = "sha256-2lpgVMExOjMVRTvX6hGRWuufwh2AIkiXaOzkN8LhZgw=";
+  description = "Markdown code formatter";
+  hash = "sha256-XrTiMkgjHOD8a2N5Ips79+D2SbM36s9Hdk7o/iwGIlc=";
   initConfig = {
     configExcludes = [ ];
     configKey = "markdown";
@@ -9,6 +9,6 @@ mkDprintPlugin {
   };
   pname = "dprint-plugin-markdown";
   updateUrl = "https://plugins.dprint.dev/dprint/markdown/latest.json";
-  url = "https://plugins.dprint.dev/markdown-0.19.0.wasm";
-  version = "0.19.0";
+  url = "https://plugins.dprint.dev/markdown-0.20.0.wasm";
+  version = "0.20.0";
 }
