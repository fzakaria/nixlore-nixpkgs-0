From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.charon: 2026.08.06 -> 2026.08.15
Date: Sat, 15 Aug 2026 19:52:24 +0000
Message-ID: <553084.patch.ed7acc0213b9@nixpkgs.nixlore.dev>
In-Reply-To: <553084@nixpkgs.nixlore.dev>
References: <553084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553084/commits/ed7acc0213b9e701e78876e2f595a98902239f23
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/charon/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/charon/default.nix b/pkgs/development/ocaml-modules/charon/default.nix
index 66c677cb0993..db85e9cfaab5 100644
--- a/pkgs/development/ocaml-modules/charon/default.nix
+++ b/pkgs/development/ocaml-modules/charon/default.nix
@@ -16,7 +16,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "charon";
-  version = "2026.08.06";
+  version = "2026.08.15";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
