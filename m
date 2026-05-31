From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] adguardian: enable __structuredAttrs
Date: Sun, 31 May 2026 08:39:11 +0000
Message-ID: <526251.patch.a23a846fffb7@nixpkgs.nixlore.dev>
In-Reply-To: <526251@nixpkgs.nixlore.dev>
References: <526251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526251/commits/a23a846fffb7a1f6a410cba2f43d9e417dc1259e
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adguardian/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ad/adguardian/package.nix b/pkgs/by-name/ad/adguardian/package.nix
index 4cb21d957dcd..dc17cd128191 100644
--- a/pkgs/by-name/ad/adguardian/package.nix
+++ b/pkgs/by-name/ad/adguardian/package.nix
@@ -7,6 +7,7 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "adguardian";
   version = "1.6.1";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Lissy93";
