From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gst123: 0.4.1 -> 0.4.1-unstable-2025-11-28
Date: Tue, 05 May 2026 11:11:11 +0000
Message-ID: <516818.patch.be1aa7bf49ce@nixpkgs.nixlore.dev>
In-Reply-To: <516818@nixpkgs.nixlore.dev>
References: <516818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516818/commits/be1aa7bf49ce600220c859016b8afa2c1c99d20f
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gst123/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gs/gst123/package.nix b/pkgs/by-name/gs/gst123/package.nix
index 5bf2cdfa75f3..c15f9ce7f108 100644
--- a/pkgs/by-name/gs/gst123/package.nix
+++ b/pkgs/by-name/gs/gst123/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gst123";
-  version = "0.4.1";
+  version = "0.4.1-unstable-2025-11-28";
 
   src = fetchFromGitHub {
     owner = "swesterfeld";
     repo = "gst123";
-    rev = finalAttrs.version;
-    hash = "sha256-7qS7JJ7EY1uFGX3FxBxgH6LzK4XUoTPHR0QVwUWRz+g=";
+    rev = "3680535cb5ab12d9bfba8f7de8cf9a83fb01fe22";
+    hash = "sha256-+thGzcmBQanj7fGRImWk4PVRFBFLVHYQIP1HYoUzglk=";
   };
 
   nativeBuildInputs = [
