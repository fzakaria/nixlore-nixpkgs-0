From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] alephone-rubicon-x: 20150620 -> 20240421
Date: Fri, 11 Dec 2026 11:43:10 +0000
Message-ID: <600745.patch.c18de49ef404@nixpkgs.nixlore.dev>
In-Reply-To: <600745@nixpkgs.nixlore.dev>
References: <600745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600745/commits/c18de49ef404e8b0ae3722df95a40751baaa2b5c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/al/alephone-rubicon-x/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alephone-rubicon-x/package.nix b/pkgs/by-name/al/alephone-rubicon-x/package.nix
index 5ac722a8ea57..04495580d65b 100644
--- a/pkgs/by-name/al/alephone-rubicon-x/package.nix
+++ b/pkgs/by-name/al/alephone-rubicon-x/package.nix
@@ -2,15 +2,15 @@
 
 alephone.makeWrapper {
   pname = "rubicon-x";
-  version = "20150620";
+  version = "20240421";
   desktopName = "Marathon-Rubicon-X";
 
   zip = fetchurl {
     url = "http://files5.bungie.org/marathon/marathonRubiconX.zip";
-    hash = "sha256-9UZii2VLDlAi0qJKq8LiMEPZDscfpLnnvuZcxROKuiQ=";
+    hash = "sha256-THghz0kLAjayCTXaHRouV9NKvugY8LvwHndxmjrHPXA=";
   };
 
-  sourceRoot = "Rubicon X ƒ";
+  sourceRoot = "Rubicon X";
 
   meta = {
     description = "Unofficial forth chapter of the Marathon series";
