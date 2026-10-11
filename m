From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnsviz: 0.11.1 -> 0.11.2
Date: Sun, 11 Oct 2026 19:03:37 +0000
Message-ID: <572921.patch.a48b7b731868@nixpkgs.nixlore.dev>
In-Reply-To: <572921@nixpkgs.nixlore.dev>
References: <572921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572921/commits/a48b7b731868a5b0bb9d46cdeb6de66a1acea347
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnsviz/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dn/dnsviz/package.nix b/pkgs/by-name/dn/dnsviz/package.nix
index 60f44a3afc0e..fd0acf0d11e0 100644
--- a/pkgs/by-name/dn/dnsviz/package.nix
+++ b/pkgs/by-name/dn/dnsviz/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "dnsviz";
-  version = "0.11.1";
+  version = "0.11.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dnsviz";
     repo = "dnsviz";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JlPikEvRPFhHcTyRJ2ZgmQOrrc6qzhbAO6+NtiN+Wqo=";
+    hash = "sha256-K31HLIDPCoQLKnsevXylspvFTc8Z4Qa9OP0J9fT5OcY=";
   };
 
   patches = [
