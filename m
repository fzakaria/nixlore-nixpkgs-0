From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alephone-pheonix: 1.3 -> 1.4.2.3
Date: Mon, 23 Nov 2026 08:30:36 +0000
Message-ID: <592018.patch.60652f537d8a@nixpkgs.nixlore.dev>
In-Reply-To: <592018@nixpkgs.nixlore.dev>
References: <592018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592018/commits/60652f537d8a222e1e89407de59bde244800a9b2
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/al/alephone-pheonix/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alephone-pheonix/package.nix b/pkgs/by-name/al/alephone-pheonix/package.nix
index 369834ada525..cc23ded72755 100644
--- a/pkgs/by-name/al/alephone-pheonix/package.nix
+++ b/pkgs/by-name/al/alephone-pheonix/package.nix
@@ -3,11 +3,15 @@
 alephone.makeWrapper {
   pname = "marathon-pheonix";
   desktopName = "Marathon-Pheonix";
-  version = "1.3";
+  version = "1.4.2.3";
 
+  # upstream only offers it on ModDB, which can't be fetched without a browser
   zip = fetchurl {
-    url = "http://simplici7y.com/version/file/998/Marathon_Phoenix_1.3.zip";
-    hash = "sha256-EicLN54di18sarKyJm2GaEJJIsvaRmlHS/TUiT6YBuQ=";
+    urls = [
+      "https://slackware.uk/~urchlay/src/Marathon_Phoenix_1.4.2.3.zip"
+      "https://web.archive.org/web/20260422175653id_/https://slackware.uk/~urchlay/src/Marathon_Phoenix_1.4.2.3.zip"
+    ];
+    hash = "sha256-LhTaCWUzJ5YHnUxC9drTOOuyQx+BS0XdKmLhTMlAMUE=";
   };
 
   meta = {
