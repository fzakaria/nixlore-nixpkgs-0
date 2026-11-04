From: "Ruud van Asseldonk" <dev@ruuda.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libressl_4_2: 4.2.1 -> 4.2.3
Date: Wed, 04 Nov 2026 22:25:55 +0000
Message-ID: <583345.patch.1c770c2ecfdd@nixpkgs.nixlore.dev>
In-Reply-To: <583345@nixpkgs.nixlore.dev>
References: <583345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583345/commits/1c770c2ecfdd8098acb091f8bca334ead05e7128
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4.2 is end of life, but upstream still received 4.2.3 on the first
anniversary of the 4.2 branch.
---
 pkgs/by-name/li/libressl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libressl/default.nix b/pkgs/by-name/li/libressl/default.nix
index 1f9cbcaef1c1..753e9c22cbd4 100644
--- a/pkgs/by-name/li/libressl/default.nix
+++ b/pkgs/by-name/li/libressl/default.nix
@@ -162,8 +162,8 @@ in
   # 4.2 was released October 2025 and will become unsupported on October 22,
   # 2026, one year after the release of OpenBSD 7.8.
   libressl_4_2 = generic {
-    version = "4.2.1";
-    hash = "sha256-bVwvWFg1iOp5H0yGRQBAcdAN+lVKW/eIoAbKHrWr1ws=";
+    version = "4.2.3";
+    hash = "sha256-QGPmWbx5VzFG0PqrAa0odi9RQazcOd8pJH/CVarfGHw=";
     patches = [
       common-cmake-install-full-dirs-patch
       tls-default-ca-patch
