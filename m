From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moserial: add wrapGAppsHook3
Date: Thu, 30 Oct 2025 14:39:14 +0000
Message-ID: <457003.patch.7b74c2c7ad22@nixpkgs.nixlore.dev>
In-Reply-To: <457003@nixpkgs.nixlore.dev>
References: <457003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457003/commits/7b74c2c7ad2213737d10b52b4f161918b05c6d07
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moserial/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mo/moserial/package.nix b/pkgs/by-name/mo/moserial/package.nix
index 91e506accfff..ec7468760dd3 100644
--- a/pkgs/by-name/mo/moserial/package.nix
+++ b/pkgs/by-name/mo/moserial/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitLab,
   autoreconfHook,
+  wrapGAppsHook3,
   intltool,
   itstool,
   pkg-config,
@@ -32,6 +33,7 @@ stdenv.mkDerivation rec {
     itstool
     pkg-config
     vala
+    wrapGAppsHook3
   ];
 
   buildInputs = [
