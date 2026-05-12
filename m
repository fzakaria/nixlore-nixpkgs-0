From: "Astrid Yu" <astrid@astrid.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] (unstable) caligula: update from v0.4.11 -> v0.5.0-rc.2
Date: Tue, 12 May 2026 23:00:55 +0000
Message-ID: <519576.patch.f7989144f8f7@nixpkgs.nixlore.dev>
In-Reply-To: <519576@nixpkgs.nixlore.dev>
References: <519576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519576/commits/f7989144f8f7be036920d3aa9636a073ece67468
X-GitHub-Login: ifd3f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caligula/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/caligula/package.nix b/pkgs/by-name/ca/caligula/package.nix
index 556d5060d481..a0b37dd573cb 100644
--- a/pkgs/by-name/ca/caligula/package.nix
+++ b/pkgs/by-name/ca/caligula/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "caligula";
-  version = "0.4.11";
+  version = "0.5.0-rc.2";
 
   src = fetchFromGitHub {
     owner = "ifd3f";
     repo = "caligula";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-2KCP7Utb785yIn8w/Ls19UPS9ylg1PtLRki87+BD+xw=";
+    hash = "sha256-6f5g+KXvaVWr0BAxvYJ1oCxWPLa/32zOIcPvirYntKA=";
   };
 
-  cargoHash = "sha256-C86wu2Pc9O7YM1TnnfotzzOQlnJXJe2zmsX04JyJsjA=";
+  cargoHash = "sha256-vfh0PKioBG7ZP8S+VLbp5iyl282rAxo/dj0VRgFgyN0=";
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
