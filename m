From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timekpr: 0.5.10 -> 0.5.11
Date: Tue, 23 Dec 2025 22:33:11 +0000
Message-ID: <473694.patch.a406e4422e76@nixpkgs.nixlore.dev>
In-Reply-To: <473694@nixpkgs.nixlore.dev>
References: <473694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473694/commits/a406e4422e76d5fd1f37da58744fed7d0409c65b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timekpr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/timekpr/package.nix b/pkgs/by-name/ti/timekpr/package.nix
index e730c482b8d7..6995cb7579db 100644
--- a/pkgs/by-name/ti/timekpr/package.nix
+++ b/pkgs/by-name/ti/timekpr/package.nix
@@ -14,12 +14,12 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "timekpr";
-  version = "0.5.10";
+  version = "0.5.11";
 
   src = fetchgit {
     url = "https://git.launchpad.net/timekpr-next";
     tag = "v${version}";
-    hash = "sha256-0vIMWIGVuyqU/eV9NmUvbBRwmONHgcmoqzPUI0XfCa0=";
+    hash = "sha256-1Xsen7v1j2t1Bi4rg1Vkx0tWG2EbP/Ilmg/56No6C9c=";
   };
 
   buildInputs = [
