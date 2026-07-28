From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] arc_unpacker: fix version, add stricDeps, __structuredAttrs
Date: Tue, 28 Jul 2026 21:40:02 +0000
Message-ID: <546836.patch.34836eadc0ac@nixpkgs.nixlore.dev>
In-Reply-To: <546836@nixpkgs.nixlore.dev>
References: <546836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546836/commits/34836eadc0acdf88ad0dec270efcfd962456d00c
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arc_unpacker/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arc_unpacker/package.nix b/pkgs/by-name/ar/arc_unpacker/package.nix
index 302c9a9fd32f..43e451368838 100644
--- a/pkgs/by-name/ar/arc_unpacker/package.nix
+++ b/pkgs/by-name/ar/arc_unpacker/package.nix
@@ -18,7 +18,10 @@
 
 stdenv.mkDerivation {
   pname = "arc_unpacker";
-  version = "unstable-2021-08-06";
+  version = "0.11-unstable-2021-09-06";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "vn-tools";
