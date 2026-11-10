From: "Andrew Prokhorenkov" <andrew.prokhorenkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex: 0.167.0 -> 0.167.1
Date: Tue, 10 Nov 2026 23:18:41 +0000
Message-ID: <586458.patch.6b2762dfbb05@nixpkgs.nixlore.dev>
In-Reply-To: <586458@nixpkgs.nixlore.dev>
References: <586458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586458/commits/6b2762dfbb05bf706e71f2365f696cf5a257bf18
X-GitHub-Login: m0nhawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codex/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index f49379412ee0..933093ffb45f 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -72,17 +72,17 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "codex";
-  version = "0.167.0";
+  version = "0.167.1";
 
   src = fetchFromGitHub {
     owner = "openai";
     repo = "codex";
     rev = finalAttrs.buildCommit;
-    hash = "sha256-9BVM0mUQ+F9QpqvnG+7x4ZXYaNTclcGLtF5DzEU5Zzg=";
+    hash = "sha256-S63Qd9OGCACz1EK/IzH6LGsZxMovk0UBkOKtv/jnQ+I=";
   };
 
   # Matching client/helper stamps; build_id() requires a full commit SHA.
-  buildCommit = "086ccc833bc9cf01024ad2dd6af7dbd421b6bf9a";
+  buildCommit = "0a94398fa60c4fac0e7659e4213a0a36e613dd46";
 
   sourceRoot = "${finalAttrs.src.name}/codex-rs";
 
