From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] ja2-stracciatella: use license module
Date: Sat, 04 Oct 2025 14:58:05 +0000
Message-ID: <448555.patch.f2d0f216f8ab@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/f2d0f216f8ab4319e10b5b02921de055f5fda988
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/ja2-stracciatella/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ja/ja2-stracciatella/package.nix b/pkgs/by-name/ja/ja2-stracciatella/package.nix
index 5ced41656169..6c3f3525a8ec 100644
--- a/pkgs/by-name/ja/ja2-stracciatella/package.nix
+++ b/pkgs/by-name/ja/ja2-stracciatella/package.nix
@@ -104,7 +104,11 @@ stdenv.mkDerivation rec {
     # Fails to build on x86_64-linux as of 2025-03-16 and potentially earlier
     broken = true;
     description = "Jagged Alliance 2, with community fixes";
-    license = "SFI Source Code license agreement";
+    license = {
+      fullName = "Strategy First Inc. Source Code License Agreement";
+      url = "https://github.com/ja2-stracciatella/ja2-stracciatella/blob/master/SFI%20Source%20Code%20license%20agreement.txt";
+      free = false;
+    };
     homepage = "https://ja2-stracciatella.github.io/";
     maintainers = [ ];
   };
