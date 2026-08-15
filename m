From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gbforth: fix version; enable strictDeps, structuredAttrs
Date: Sat, 15 Aug 2026 23:55:46 +0000
Message-ID: <553157.patch.ef264680d31a@nixpkgs.nixlore.dev>
In-Reply-To: <553157@nixpkgs.nixlore.dev>
References: <553157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553157/commits/ef264680d31a0469903171d5701e0820449af8bd
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gb/gbforth/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gb/gbforth/package.nix b/pkgs/by-name/gb/gbforth/package.nix
index 31a2f92e6152..9da7e3bf1969 100644
--- a/pkgs/by-name/gb/gbforth/package.nix
+++ b/pkgs/by-name/gb/gbforth/package.nix
@@ -10,7 +10,10 @@
 
 stdenv.mkDerivation {
   pname = "gbforth";
-  version = "unstable-2025-10-08";
+  version = "0-unstable-2025-10-08";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "ams-hackers";
