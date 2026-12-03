From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/42] grayjay: libz -> zlib
Date: Thu, 03 Dec 2026 15:31:38 +0000
Message-ID: <597089.patch.7b50c8a55925@nixpkgs.nixlore.dev>
In-Reply-To: <597089@nixpkgs.nixlore.dev>
References: <597089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597089/commits/7b50c8a55925128eb765d223a164535e928b3978
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grayjay/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
index 7a1ad6fc179c..49f9a224bc1f 100644
--- a/pkgs/by-name/gr/grayjay/package.nix
+++ b/pkgs/by-name/gr/grayjay/package.nix
@@ -8,7 +8,7 @@
   curl-impersonate,
   libsodium,
   sqlite,
-  libz,
+  zlib,
   icu,
   openssl,
   libgbm,
@@ -181,7 +181,7 @@ buildDotnetModule (finalAttrs: {
   '';
 
   runtimeDeps = [
-    libz
+    zlib
 
     libxcomposite
     libxdamage
