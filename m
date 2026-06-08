From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] woeusb-ng: add ntfs3g dependency
Date: Mon, 08 Jun 2026 16:48:35 +0000
Message-ID: <529597.patch.8240fc2f01a2@nixpkgs.nixlore.dev>
In-Reply-To: <529597@nixpkgs.nixlore.dev>
References: <529597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529597/commits/8240fc2f01a27ec6454f416745dd216a5c366858
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/woeusb-ng/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wo/woeusb-ng/package.nix b/pkgs/by-name/wo/woeusb-ng/package.nix
index a68853dd6e4f..e6fef0592ad1 100644
--- a/pkgs/by-name/wo/woeusb-ng/package.nix
+++ b/pkgs/by-name/wo/woeusb-ng/package.nix
@@ -6,6 +6,7 @@
   p7zip,
   parted,
   grub2,
+  ntfs3g,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -35,6 +36,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
           p7zip
           parted
           grub2
+          ntfs3g
         ]
       }"
     )
