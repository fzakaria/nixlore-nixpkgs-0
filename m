From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ficsit-cli: 0.7.0 -> 0.7.1
Date: Thu, 09 Jul 2026 13:05:43 +0000
Message-ID: <539985.patch.e12cc52e41e2@nixpkgs.nixlore.dev>
In-Reply-To: <539985@nixpkgs.nixlore.dev>
References: <539985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539985/commits/e12cc52e41e24acf0d9f6d535e65a493a68016e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/ficsit-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/ficsit-cli/package.nix b/pkgs/by-name/fi/ficsit-cli/package.nix
index ed01091e919c..17167189068f 100644
--- a/pkgs/by-name/fi/ficsit-cli/package.nix
+++ b/pkgs/by-name/fi/ficsit-cli/package.nix
@@ -6,14 +6,14 @@
 }:
 buildGoModule rec {
   pname = "ficsit-cli";
-  version = "0.7.0";
+  version = "0.7.1";
   commit = "5dc8bdbaf6e8d9b1bcd2895e389d9d072d454e15";
 
   src = fetchFromGitHub {
     owner = "satisfactorymodding";
     repo = "ficsit-cli";
     tag = "v${version}";
-    hash = "sha256-Qwhz1Wc0yYfEqN3iO7iZKK57oxirl2j+z3rcfJPUxhc=";
+    hash = "sha256-YlwdP7afLsiOaIFKgUIkZXyqTPARgb2Iww/3eFgUcRs=";
   };
 
   ldflags = [
