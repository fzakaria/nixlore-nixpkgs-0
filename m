From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpauth: 2.6.5 -> 3.1.0
Date: Thu, 22 Oct 2026 15:05:12 +0000
Message-ID: <577414.patch.f6b2126d7efd@nixpkgs.nixlore.dev>
In-Reply-To: <577414@nixpkgs.nixlore.dev>
References: <577414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577414/commits/f6b2126d7efd4664c892966675e8615d402fd346
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpauth/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gp/gpauth/package.nix b/pkgs/by-name/gp/gpauth/package.nix
index 7480e97f8080..231e774fe9f0 100644
--- a/pkgs/by-name/gp/gpauth/package.nix
+++ b/pkgs/by-name/gp/gpauth/package.nix
@@ -15,19 +15,19 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gpauth";
-  version = "2.6.5";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "yuezk";
     repo = "GlobalProtect-openconnect";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WCCSd20qkDtJ88ru+ufFZrNQZSKkCzYo5fZpbB7Sn7o=";
+    hash = "sha256-0sB/u3Dv6G5VQMhFBoTJNxdwqFDLGgWCAAfrL5IgYIs=";
     fetchSubmodules = true;
   };
 
   buildAndTestSubdir = "apps/gpauth";
 
-  cargoHash = "sha256-6+x5SRQHIchtkdYZAZl+b28hMCaiQHrp9i3tMsN3DhE=";
+  cargoHash = "sha256-QkUl87XejDpujdTZhsStSRZqban0H5oxhgMZoLLvKEU=";
 
   nativeBuildInputs = [
     perl
