From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eliza: 0-unstable-2026-10-25 -> 0-unstable-2026-11-30
Date: Mon, 07 Dec 2026 12:10:05 +0000
Message-ID: <598733.patch.367b280560ea@nixpkgs.nixlore.dev>
In-Reply-To: <598733@nixpkgs.nixlore.dev>
References: <598733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598733/commits/367b280560ea33f4a3022958391f47cf048e8bf9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/eliza/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/el/eliza/package.nix b/pkgs/by-name/el/eliza/package.nix
index bbd2df0f4655..2d040b9ed33d 100644
--- a/pkgs/by-name/el/eliza/package.nix
+++ b/pkgs/by-name/el/eliza/package.nix
@@ -7,12 +7,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eliza";
-  version = "0-unstable-2026-10-25";
+  version = "0-unstable-2026-11-30";
   src = fetchFromGitHub {
     owner = "anthay";
     repo = "ELIZA";
-    rev = "30eb61bc1c36a439b344276110e4942a42b0e7a4";
-    hash = "sha256-qLnV6ABc0m/QcZxlNSHS94DbDaaZfpwmfbQznJikg8c=";
+    rev = "8c8a4e96cf7d6159fef66d4ab37ded6a1755d778";
+    hash = "sha256-1i1uAMSolQSSzq0hwy/PJXaEkBOwFmXSPqpfvHi1S6g=";
   };
 
   doCheck = true;
