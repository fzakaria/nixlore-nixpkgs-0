From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tarts: 0.1.25 -> 0.1.26
Date: Fri, 09 Oct 2026 14:08:14 +0000
Message-ID: <572136.patch.1f1aea233914@nixpkgs.nixlore.dev>
In-Reply-To: <572136@nixpkgs.nixlore.dev>
References: <572136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572136/commits/1f1aea233914f05d04cf0743f4cd0f2f6546412a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tarts/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tarts/package.nix b/pkgs/by-name/ta/tarts/package.nix
index 7b29e6943e6d..10a39352f403 100644
--- a/pkgs/by-name/ta/tarts/package.nix
+++ b/pkgs/by-name/ta/tarts/package.nix
@@ -5,16 +5,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tarts";
-  version = "0.1.25";
+  version = "0.1.26";
 
   src = fetchFromGitHub {
     owner = "oiwn";
     repo = "tarts";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-l1IJFPRk+JM+JBx7/YFB0IBryzo5ce/ekiJ7Ru2sjKE=";
+    hash = "sha256-IhK74R43ylJqT7eESY/ko/0+PfvJeJav/lERrVM0ZOA=";
   };
 
-  cargoHash = "sha256-6ptR3TjKxqyo5kUgnIyLEpLN9Lw8sFcTiZ4jgn68x5Q=";
+  cargoHash = "sha256-gMifRr9cTLIOz6jbjYDUS/JQJL/lOfYzt8w0PT9+Q+M=";
 
   meta = {
     description = "Screen saves and visual effects for your terminal";
