From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obfs4: 0.9.0 -> 0.10.0
Date: Sat, 07 Nov 2026 09:54:23 +0000
Message-ID: <584359.patch.8bcdec9ef275@nixpkgs.nixlore.dev>
In-Reply-To: <584359@nixpkgs.nixlore.dev>
References: <584359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584359/commits/8bcdec9ef2758e4f684603383ddd34e9e469e262
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obfs4/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ob/obfs4/package.nix b/pkgs/by-name/ob/obfs4/package.nix
index 5aabf5eb28a9..4e3d42d77703 100644
--- a/pkgs/by-name/ob/obfs4/package.nix
+++ b/pkgs/by-name/ob/obfs4/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "obfs4";
-  version = "0.9.0";
+  version = "0.10.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.torproject.org";
@@ -19,10 +19,10 @@ buildGoModule (finalAttrs: {
     # will collide with lyrebird Gtk3 program.
     repo = "lyrebird";
     tag = finalAttrs.version;
-    hash = "sha256-6zxGK6ZbYBEtsmlpNvQ9TVpiPPYKYv2hAE8Sq6mc/GM=";
+    hash = "sha256-E8rGC2vAc40tkKxa2+sgFcuEFGkhDpnXNkqFwDpy3Mw=";
   };
 
-  vendorHash = "sha256-73ynRbmX3/Czv9juBbNA3/d0kPks222pfCnkVit8MpY=";
+  vendorHash = "sha256-deeA38W+0ffSy4mtRRe+NtirCaLGHfOVjkFH5YTmzus=";
 
   ldflags = [
     "-s"
