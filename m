From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libhomfly: 1.04 -> 1.05
Date: Fri, 20 Nov 2026 06:10:32 +0000
Message-ID: <590747.patch.5598bca0f1d5@nixpkgs.nixlore.dev>
In-Reply-To: <590747@nixpkgs.nixlore.dev>
References: <590747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590747/commits/5598bca0f1d51d27f9263eb13dd74b24d5042780
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libhomfly/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libhomfly/package.nix b/pkgs/by-name/li/libhomfly/package.nix
index c616f38fac3d..71ad56661c12 100644
--- a/pkgs/by-name/li/libhomfly/package.nix
+++ b/pkgs/by-name/li/libhomfly/package.nix
@@ -8,14 +8,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.04";
+  version = "1.05";
   pname = "libhomfly";
 
   src = fetchFromGitHub {
     owner = "miguelmarco";
     repo = "libhomfly";
     rev = finalAttrs.version;
-    hash = "sha256-ND2ZBKwHlRYTqxC+ltkCQ2lolNAkhZZm5hriIaOLqC4=";
+    hash = "sha256-FDlHiwZW4+JV0n34OyJmO3WDNjSnNRx0nQIyAEXwhfc=";
   };
 
   buildInputs = [
