From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python314Packages.doublemetaphone: set dontCheckPythonMetadata
Date: Mon, 07 Sep 2026 23:30:25 +0000
Message-ID: <561084.patch.49c40ffccb36@nixpkgs.nixlore.dev>
In-Reply-To: <561084@nixpkgs.nixlore.dev>
References: <561084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561084/commits/49c40ffccb36b298e1114b2a863d47c34a560ab0
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/doublemetaphone/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/doublemetaphone/default.nix b/pkgs/development/python-modules/doublemetaphone/default.nix
index a5fe45fea786..9613e338b767 100644
--- a/pkgs/development/python-modules/doublemetaphone/default.nix
+++ b/pkgs/development/python-modules/doublemetaphone/default.nix
@@ -41,6 +41,9 @@ buildPythonPackage rec {
     "doublemetaphone"
   ];
 
+  # packaging.version.InvalidVersion: Invalid version: '1.2i'
+  dontCheckPythonMetadata = true;
+
   meta = {
     description = "Python wrapper for Double Metaphone phonetic encoding algorithm";
     homepage = "https://github.com/dedupeio/doublemetaphone";
