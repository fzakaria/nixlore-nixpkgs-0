From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.discordpy: 2.6.4 -> 2.7.0
Date: Tue, 03 Mar 2026 10:46:13 +0000
Message-ID: <496171.patch.751dbb0dc5d2@nixpkgs.nixlore.dev>
In-Reply-To: <496171@nixpkgs.nixlore.dev>
References: <496171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496171/commits/751dbb0dc5d24f36b6df201aab633b3f3264b077
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/discordpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/discordpy/default.nix b/pkgs/development/python-modules/discordpy/default.nix
index c25332464f07..72f08d50237d 100644
--- a/pkgs/development/python-modules/discordpy/default.nix
+++ b/pkgs/development/python-modules/discordpy/default.nix
@@ -14,7 +14,7 @@
 
 let
   pname = "discord.py";
-  version = "2.6.4";
+  version = "2.7.0";
 in
 buildPythonPackage {
   inherit pname version;
@@ -24,7 +24,7 @@ buildPythonPackage {
     owner = "Rapptz";
     repo = "discord.py";
     tag = "v${version}";
-    hash = "sha256-glFXgTNdOQ3cG/jlvi/1ASon2HpcoKli45IhLhjpIvA=";
+    hash = "sha256-FltrGHXIfhghezl0plfH4nk7XpCNKbeF2hbokmRWUvw=";
   };
 
   build-system = [ setuptools ];
