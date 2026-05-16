From: "Oughie" <123173954+Oughie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clock-rs: 0.2.0 -> 0.2.1
Date: Sat, 16 May 2026 18:56:10 +0000
Message-ID: <521055.patch.997b96b5f97f@nixpkgs.nixlore.dev>
In-Reply-To: <521055@nixpkgs.nixlore.dev>
References: <521055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521055/commits/997b96b5f97f91c8cdc41735001c6324344d8a0c
X-GitHub-Login: Oughie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clock-rs/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cl/clock-rs/package.nix b/pkgs/by-name/cl/clock-rs/package.nix
index 1007f978bd74..41ffdb1554e0 100644
--- a/pkgs/by-name/cl/clock-rs/package.nix
+++ b/pkgs/by-name/cl/clock-rs/package.nix
@@ -6,18 +6,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "clock-rs";
-  version = "0.2.0";
+  version = "0.2.1";
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Oughie";
     repo = "clock-rs";
-    tag = finalAttrs.version;
-    hash = "sha256-mC7jZ0ZCSfjpF+p2TtNjt7oRowYkOujSkbuFzChYJ3U=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+seec4U4huHOavrzPrweir2pHJ+K/i/xoxpgKHqr008=";
   };
 
-  cargoHash = "sha256-K5AdTjRz1GEWmbqW/D/7faYABUo71tpiyyOrCjHd1GM=";
+  cargoHash = "sha256-N8WDaVqgm3naLmC6VcJJ3X05u0sGUsvCfzIssSHNC3w=";
 
   meta = {
     description = "Modern, digital clock that effortlessly runs in your terminal";
