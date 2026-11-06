From: "Ruud van Asseldonk" <dev@ruuda.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libressl_4_2: 4.2.1 -> 4.2.3
Date: Fri, 06 Nov 2026 21:21:45 +0000
Message-ID: <584163.patch.8f3a5621d853@nixpkgs.nixlore.dev>
In-Reply-To: <584163@nixpkgs.nixlore.dev>
References: <584163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584163/commits/8f3a5621d853b0e3544888d8fd119f8163aed759
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4.2 is end of life, but upstream still received 4.2.3 on the first
anniversary of the 4.2 branch.

(cherry picked from commit 1c770c2ecfdd8098acb091f8bca334ead05e7128)
---
 pkgs/by-name/li/libressl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libressl/default.nix b/pkgs/by-name/li/libressl/default.nix
index 4bf139efc381..d13e45db51bc 100644
--- a/pkgs/by-name/li/libressl/default.nix
+++ b/pkgs/by-name/li/libressl/default.nix
@@ -144,8 +144,8 @@ in
   # 4.2 was released October 2025 and will become unsupported on October 22,
   # 2026, one year after the release of OpenBSD 7.8.
   libressl_4_2 = generic {
-    version = "4.2.1";
-    hash = "sha256-bVwvWFg1iOp5H0yGRQBAcdAN+lVKW/eIoAbKHrWr1ws=";
+    version = "4.2.3";
+    hash = "sha256-QGPmWbx5VzFG0PqrAa0odi9RQazcOd8pJH/CVarfGHw=";
     patches = [
       common-cmake-install-full-dirs-patch
     ];
