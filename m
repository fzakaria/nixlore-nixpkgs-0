From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] quick-sasl: 0.13.2 -> 0.14.0
Date: Wed, 24 Jun 2026 19:15:15 +0000
Message-ID: <535045.patch.656a40102db6@nixpkgs.nixlore.dev>
In-Reply-To: <535045@nixpkgs.nixlore.dev>
References: <535045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535045/commits/656a40102db68794d5b3ef77fce58fac5ab8e938
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quick-sasl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quick-sasl/package.nix b/pkgs/by-name/qu/quick-sasl/package.nix
index 8c778e617d56..c322e79d7d5f 100644
--- a/pkgs/by-name/qu/quick-sasl/package.nix
+++ b/pkgs/by-name/qu/quick-sasl/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "quick-sasl";
-  version = "0.13.2";
+  version = "0.14.0";
 
   src = fetchFromGitLab {
     owner = "arpa2";
     repo = "quick-sasl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kMKZRromm/hb9PZwvWAzmJorSqTB8xMIbWASfSjajiQ=";
+    hash = "sha256-RVk44Ioaennw088HFxdAMU744aqw3ii8v8cJqjlVmno=";
   };
 
   strictDeps = true;
