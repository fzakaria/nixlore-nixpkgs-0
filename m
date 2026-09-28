From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/33] ja2-stracciatella: make use of `lib.licenses.mkLicense`
Date: Mon, 28 Sep 2026 21:05:07 +0000
Message-ID: <568021.patch.12b6443eb9f7@nixpkgs.nixlore.dev>
In-Reply-To: <568021@nixpkgs.nixlore.dev>
References: <568021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568021/commits/12b6443eb9f770b329cccd6467479ac482790b6a
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/ja2-stracciatella/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ja/ja2-stracciatella/package.nix b/pkgs/by-name/ja/ja2-stracciatella/package.nix
index 6c3f3525a8ec..6c3ec9f82fc3 100644
--- a/pkgs/by-name/ja/ja2-stracciatella/package.nix
+++ b/pkgs/by-name/ja/ja2-stracciatella/package.nix
@@ -104,7 +104,8 @@ stdenv.mkDerivation rec {
     # Fails to build on x86_64-linux as of 2025-03-16 and potentially earlier
     broken = true;
     description = "Jagged Alliance 2, with community fixes";
-    license = {
+    license = lib.licenses.mkLicense {
+      shortName = "strategyFirst";
       fullName = "Strategy First Inc. Source Code License Agreement";
       url = "https://github.com/ja2-stracciatella/ja2-stracciatella/blob/master/SFI%20Source%20Code%20license%20agreement.txt";
       free = false;
