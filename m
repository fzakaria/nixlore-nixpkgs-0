From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruff: 0.17.4 -> 0.17.6
Date: Thu, 03 Dec 2026 06:04:24 +0000
Message-ID: <596922.patch.f51bcab9bf34@nixpkgs.nixlore.dev>
In-Reply-To: <596922@nixpkgs.nixlore.dev>
References: <596922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596922/commits/f51bcab9bf342e3a31df44c50397833cdcf70fd6
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/astral-sh/ruff/compare/0.17.4...0.17.6

Changelog: https://github.com/astral-sh/ruff/releases/tag/0.17.6
---
 pkgs/by-name/ru/ruff/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/ruff/package.nix b/pkgs/by-name/ru/ruff/package.nix
index d9a56fcbd8f8..a510089cfe5d 100644
--- a/pkgs/by-name/ru/ruff/package.nix
+++ b/pkgs/by-name/ru/ruff/package.nix
@@ -18,7 +18,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ruff";
-  version = "0.17.4";
+  version = "0.17.6";
 
   __structuredAttrs = true;
 
@@ -26,12 +26,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "astral-sh";
     repo = "ruff";
     tag = finalAttrs.version;
-    hash = "sha256-63UsA1N75qOBkStpaZN7TjPZiZx0LuiL4fzjgVYS3Ek=";
+    hash = "sha256-tvpUTdMRRWNxuAxCU0rWIU4Lt67+aazmmacKgnB6xKo=";
   };
 
   cargoBuildFlags = [ "--package=ruff" ];
 
-  cargoHash = "sha256-N+xOMGpz1NIS7ZX/YwmJLCeK3/LEhXPGdUN2bZ7ZFR0=";
+  cargoHash = "sha256-3Is1vACExGKqqiINJqS324WJNz1NI36G3k9zgV1RrKg=";
 
   nativeBuildInputs = [
     installShellFiles
