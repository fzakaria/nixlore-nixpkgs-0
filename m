From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atheme: 7.2.12-unstable-2026-05-12 -> 7.2.12-unstable-2026-06-06
Date: Sun, 07 Jun 2026 22:49:12 +0000
Message-ID: <529298.patch.d251903c0e1c@nixpkgs.nixlore.dev>
In-Reply-To: <529298@nixpkgs.nixlore.dev>
References: <529298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529298/commits/d251903c0e1c800de194dedb2de4a6596c7f294a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atheme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/at/atheme/package.nix b/pkgs/by-name/at/atheme/package.nix
index d465ca95425e..84072a66fe16 100644
--- a/pkgs/by-name/at/atheme/package.nix
+++ b/pkgs/by-name/at/atheme/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "atheme";
-  version = "7.2.12-unstable-2026-05-12";
+  version = "7.2.12-unstable-2026-06-06";
 
   src = fetchFromGitHub {
     owner = "atheme";
     repo = "atheme";
-    rev = "23071cdf2c7b20210799218b485f97f06311b41f";
-    hash = "sha256-e7pD4ZXQ3irrpJJSDRuJu2pVMjxVe8AUzzVL5yCb9PA=";
+    rev = "b8b23c51cda120f2cfc5af9ac639cd257575f2ce";
+    hash = "sha256-+hOJH9tK78fNrxKyergHqMWaY0yBiFEWssS/r9IOQT0=";
     # for modules and pinned libmowgli
     fetchSubmodules = true;
     # configure checks for git tree
