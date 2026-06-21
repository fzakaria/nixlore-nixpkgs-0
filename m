From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tau-radio: 0.2.3 -> 0.2.101
Date: Sun, 21 Jun 2026 00:51:01 +0000
Message-ID: <533783.patch.d3bf69491bf5@nixpkgs.nixlore.dev>
In-Reply-To: <533783@nixpkgs.nixlore.dev>
References: <533783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533783/commits/d3bf69491bf5b1a3db68a7a46810cb7f55d6cdea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tau-radio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tau-radio/package.nix b/pkgs/by-name/ta/tau-radio/package.nix
index fe1b1b485368..1b58788a075c 100644
--- a/pkgs/by-name/ta/tau-radio/package.nix
+++ b/pkgs/by-name/ta/tau-radio/package.nix
@@ -18,17 +18,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tau-radio";
-  version = "0.2.3";
+  version = "0.2.101";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "tau-org";
     repo = "tau-radio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1SKlZ+htlCsO7ClZDbFbKyw8v9zgV5pKDEtL57D49f8=";
+    hash = "sha256-uRrUH1BflX5xsCs3ATplMhry6b4hqnpZSQ/3HQ9npVQ=";
   };
 
-  cargoHash = "sha256-X1uHKYgt9ddvr/cBDW9HaHawG5uv2sU416jyL/XTPF4=";
+  cargoHash = "sha256-zqucj1iNsUdA06D+tDyYkevF/gio31JmcP00bk5PC18=";
 
   nativeBuildInputs = [
     pkg-config
