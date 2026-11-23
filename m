From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alephone-pathways-into-darkness: 1.1.1 -> 1.4
Date: Mon, 23 Nov 2026 08:04:05 +0000
Message-ID: <592002.patch.00338b5d7528@nixpkgs.nixlore.dev>
In-Reply-To: <592002@nixpkgs.nixlore.dev>
References: <592002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592002/commits/00338b5d75281d7e008999eebb4c9f36c418816a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/al/alephone-pathways-into-darkness/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alephone-pathways-into-darkness/package.nix b/pkgs/by-name/al/alephone-pathways-into-darkness/package.nix
index f88a61d74cee..93e0a608cf4a 100644
--- a/pkgs/by-name/al/alephone-pathways-into-darkness/package.nix
+++ b/pkgs/by-name/al/alephone-pathways-into-darkness/package.nix
@@ -3,11 +3,11 @@
 alephone.makeWrapper {
   pname = "pathways-into-darkness";
   desktopName = "Pathways-Into-Darkness";
-  version = "1.1.1";
+  version = "1.4";
 
   zip = fetchurl {
-    url = "http://simplici7y.com/version/file/1185/AOPID_v1.1.1.zip";
-    hash = "sha256-j/x1Mp2snZAwttaffuaTU8II/zcrm4+4PrrYwpnsA3U=";
+    url = "https://simplici7y.s3.amazonaws.com/static/versions/item-7101/06de0635-0375-49c8-9cc2-bba1ebe26259/AOPID_v1.4.zip";
+    hash = "sha256-mLsVZtO9OOJDg3bFErIZjrgUevq+gqXiSc9tE+liL2k=";
   };
 
   meta = {
