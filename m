From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] footswitch: fix version, modernize
Date: Sat, 15 Aug 2026 21:25:55 +0000
Message-ID: <553124.patch.eb5f2b31d541@nixpkgs.nixlore.dev>
In-Reply-To: <553124@nixpkgs.nixlore.dev>
References: <553124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553124/commits/eb5f2b31d54196b4cc6f5813a78a16aaaf74e033
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/footswitch/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/footswitch/package.nix b/pkgs/by-name/fo/footswitch/package.nix
index bd1f6a1e0078..692f7a779a4c 100644
--- a/pkgs/by-name/fo/footswitch/package.nix
+++ b/pkgs/by-name/fo/footswitch/package.nix
@@ -9,7 +9,10 @@
 
 stdenv.mkDerivation {
   pname = "footswitch";
-  version = "unstable-2023-10-10";
+  version = "1.0-unstable-2023-10-10";
+
+  __finalAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "rgerganov";
