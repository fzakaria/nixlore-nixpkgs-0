From: "Martin Becze" <martin@becze.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] diypresso-client: add __structuredAttrs
Date: Mon, 04 May 2026 11:13:18 +0000
Message-ID: <516462.patch.81487308874b@nixpkgs.nixlore.dev>
In-Reply-To: <516462@nixpkgs.nixlore.dev>
References: <516462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516462/commits/81487308874bcd5a833a6bb00df2aeac72601ecc
X-GitHub-Login: wanderer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diypresso-client/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/di/diypresso-client/package.nix b/pkgs/by-name/di/diypresso-client/package.nix
index fab06d102777..ecc96cbfa8ce 100644
--- a/pkgs/by-name/di/diypresso-client/package.nix
+++ b/pkgs/by-name/di/diypresso-client/package.nix
@@ -12,6 +12,8 @@
   bossa,
 }:
 stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "diypresso-client";
   version = "1.0.1";
 
