From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ficsit-cli: 0.6.1 -> 0.7.0
Date: Tue, 02 Jun 2026 08:58:40 +0000
Message-ID: <527059.patch.5912fb4e2765@nixpkgs.nixlore.dev>
In-Reply-To: <527059@nixpkgs.nixlore.dev>
References: <527059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527059/commits/5912fb4e27651cf8364b1fe5cd31e1f38525b640
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/ficsit-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/ficsit-cli/package.nix b/pkgs/by-name/fi/ficsit-cli/package.nix
index 6ebc44682a92..ed01091e919c 100644
--- a/pkgs/by-name/fi/ficsit-cli/package.nix
+++ b/pkgs/by-name/fi/ficsit-cli/package.nix
@@ -6,14 +6,14 @@
 }:
 buildGoModule rec {
   pname = "ficsit-cli";
-  version = "0.6.1";
+  version = "0.7.0";
   commit = "5dc8bdbaf6e8d9b1bcd2895e389d9d072d454e15";
 
   src = fetchFromGitHub {
     owner = "satisfactorymodding";
     repo = "ficsit-cli";
     tag = "v${version}";
-    hash = "sha256-eQbHGxxI7g543XlV5y1Np8QTUsfAJdbG9sPXKbUmluc=";
+    hash = "sha256-Qwhz1Wc0yYfEqN3iO7iZKK57oxirl2j+z3rcfJPUxhc=";
   };
 
   ldflags = [
