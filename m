From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kcl: 0.13.2 -> 0.13.3
Date: Fri, 20 Nov 2026 19:31:49 +0000
Message-ID: <590975.patch.90bd049e9440@nixpkgs.nixlore.dev>
In-Reply-To: <590975@nixpkgs.nixlore.dev>
References: <590975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590975/commits/90bd049e9440709ed23f061d604504b5a592a399
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kc/kcl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kc/kcl/package.nix b/pkgs/by-name/kc/kcl/package.nix
index 4830454051d2..4ff1ecfce04b 100644
--- a/pkgs/by-name/kc/kcl/package.nix
+++ b/pkgs/by-name/kc/kcl/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "kcl";
-  version = "0.13.2";
+  version = "0.13.3";
 
   src = fetchFromGitHub {
     owner = "kcl-lang";
     repo = "cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-NtFSCU1/iAgSaMAIuJQcyf7mBFJ6AHdgDXED1XO6DvI=";
+    hash = "sha256-+Pu1xod8AKToxRTWICxjCBHlnkF0vEFGYFwXfhc9ckk=";
   };
 
   vendorHash = "sha256-8QiD87wJfUVfQp9B0wMGNhvZIcLzPDDhFaV5sFvx7wA=";
