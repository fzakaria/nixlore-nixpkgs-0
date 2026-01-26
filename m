From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] documentation-highlighter: set pname and version
Date: Mon, 26 Jan 2026 22:55:16 +0000
Message-ID: <484199.patch.026bdf057c11@nixpkgs.nixlore.dev>
In-Reply-To: <484199@nixpkgs.nixlore.dev>
References: <484199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484199/commits/026bdf057c115114322af2d4679b2fda72850e5d
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/documentation-highlighter/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/misc/documentation-highlighter/default.nix b/pkgs/misc/documentation-highlighter/default.nix
index 55716e436636..7350b2c7c5e0 100644
--- a/pkgs/misc/documentation-highlighter/default.nix
+++ b/pkgs/misc/documentation-highlighter/default.nix
@@ -1,6 +1,9 @@
 { lib, runCommand }:
 runCommand "documentation-highlighter"
   {
+    pname = "documentation-highlighter";
+    version = "11.9.0";
+
     meta = {
       description = "Highlight.js sources for the Nix Ecosystem's documentation";
       homepage = "https://highlightjs.org";
