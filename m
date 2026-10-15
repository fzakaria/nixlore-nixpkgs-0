From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xsnow: 3.9.0 -> 3.9.7
Date: Thu, 15 Oct 2026 05:22:23 +0000
Message-ID: <574253.patch.f37afef1fe08@nixpkgs.nixlore.dev>
In-Reply-To: <574253@nixpkgs.nixlore.dev>
References: <574253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574253/commits/f37afef1fe08a9cdf8e4f1e4537327d7091a231b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xs/xsnow/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xs/xsnow/package.nix b/pkgs/by-name/xs/xsnow/package.nix
index 350d400acbe1..d28c39a4688e 100644
--- a/pkgs/by-name/xs/xsnow/package.nix
+++ b/pkgs/by-name/xs/xsnow/package.nix
@@ -15,11 +15,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xsnow";
-  version = "3.9.0";
+  version = "3.9.7";
 
   src = fetchurl {
     url = "https://ratrabbit.nl/downloads/xsnow/xsnow-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-PMZsxZUmVHZwU6+KBPMq8sjyt42jlrXazgk7DGc9bvo=";
+    sha256 = "sha256-cGp/yelojhLwECPk0WRl+yPUeH6KMD4EhuEH/3pEjOw=";
   };
 
   nativeBuildInputs = [
