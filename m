From: "RAVENz46" <RAVENz46@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] high-tide: fix stream error
Date: Fri, 18 Jul 2025 15:04:06 +0000
Message-ID: <426412.patch.ecc3380cec40@nixpkgs.nixlore.dev>
In-Reply-To: <426412@nixpkgs.nixlore.dev>
References: <426412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426412/commits/ecc3380cec40c1d7e118251bfc72adaf647c6e17
X-GitHub-Login: RAVENz46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/high-tide/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/hi/high-tide/package.nix b/pkgs/by-name/hi/high-tide/package.nix
index 88c0abe2c1e9..e79aca629c7c 100644
--- a/pkgs/by-name/hi/high-tide/package.nix
+++ b/pkgs/by-name/hi/high-tide/package.nix
@@ -13,6 +13,7 @@
   libsecret,
   libportal,
   nix-update-script,
+  glib-networking,
 }:
 
 python313Packages.buildPythonApplication rec {
@@ -40,6 +41,7 @@ python313Packages.buildPythonApplication rec {
     [
       libadwaita
       libportal
+      glib-networking
     ]
     ++ (with gst_all_1; [
       gstreamer
