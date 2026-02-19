From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ettercap: 0.8.4-unstable -> 0.8.4
Date: Thu, 19 Feb 2026 08:01:09 +0000
Message-ID: <492005.patch.8fe13bdae711@nixpkgs.nixlore.dev>
In-Reply-To: <492005@nixpkgs.nixlore.dev>
References: <492005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492005/commits/8fe13bdae711834c429d392964da60f6aac6ae4d
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/ettercap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/et/ettercap/package.nix b/pkgs/by-name/et/ettercap/package.nix
index a34721462648..6a713122c35e 100644
--- a/pkgs/by-name/et/ettercap/package.nix
+++ b/pkgs/by-name/et/ettercap/package.nix
@@ -24,12 +24,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ettercap";
-  version = "0.8.4-unstable-2025-07-16";
+  version = "0.8.4";
 
   src = fetchFromGitHub {
     owner = "Ettercap";
     repo = "ettercap";
-    rev = "26ef2d2e1432b866460f9c4ddf9e4dce3db1a5ab";
+    rev = finalAttrs.version;
     hash = "sha256-T3LsOD2LGbk4f5un3l5Ybf5/kgYQJfw7lGa2UXB/brY=";
   };
 
