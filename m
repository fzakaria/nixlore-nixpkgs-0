From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pacemaker: 3.0.1 -> 3.0.3
Date: Mon, 08 Jun 2026 22:40:58 +0000
Message-ID: <529695.patch.9b0df2ff107b@nixpkgs.nixlore.dev>
In-Reply-To: <529695@nixpkgs.nixlore.dev>
References: <529695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529695/commits/9b0df2ff107befcf7dcdb3703b5398ed7a827aa2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pacemaker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/pacemaker/package.nix b/pkgs/by-name/pa/pacemaker/package.nix
index 7d670749fe05..33b43701ebda 100644
--- a/pkgs/by-name/pa/pacemaker/package.nix
+++ b/pkgs/by-name/pa/pacemaker/package.nix
@@ -36,13 +36,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pacemaker";
-  version = "3.0.1";
+  version = "3.0.3";
 
   src = fetchFromGitHub {
     owner = "ClusterLabs";
     repo = "pacemaker";
     tag = "Pacemaker-${finalAttrs.version}";
-    hash = "sha256-23YkNzqiimLy/KjO+hxVQQ4rUhSEhn5Oc2jUJO/VRo0=";
+    hash = "sha256-O1WghbtSLpC9UPL1Etye4ydkCOUP65cFhBovd5TfEo4=";
   };
 
   outputs = [ "out" ] ++ lib.optionals withManpages [ "man" ];
