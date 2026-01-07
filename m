From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] responder: 3.1.7.0 -> 3.2.0.0
Date: Wed, 07 Jan 2026 03:58:45 +0000
Message-ID: <477622.patch.556d1a0018b5@nixpkgs.nixlore.dev>
In-Reply-To: <477622@nixpkgs.nixlore.dev>
References: <477622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477622/commits/556d1a0018b52c5d176da46a29e7ff18c2d24672
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/responder/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/responder/package.nix b/pkgs/by-name/re/responder/package.nix
index ff812efef4a6..3902b4aa041e 100644
--- a/pkgs/by-name/re/responder/package.nix
+++ b/pkgs/by-name/re/responder/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "responder";
-  version = "3.1.7.0";
+  version = "3.2.0.0";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "lgandx";
     repo = "Responder";
     tag = "v${version}";
-    hash = "sha256-ZC74VFnixSc97fRkRSOJmc39YLIP95qAUFydIcyzNdo=";
+    hash = "sha256-2E1V5rnIvshSYV7F1iMr/1yGdSGQRCUdEwsTzJvVhaw=";
   };
 
   nativeBuildInputs = [
