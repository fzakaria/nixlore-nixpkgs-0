From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcp: 0.24.8 -> 0.24.9
Date: Sun, 01 Nov 2026 12:04:08 +0000
Message-ID: <581727.patch.0cace6a69149@nixpkgs.nixlore.dev>
In-Reply-To: <581727@nixpkgs.nixlore.dev>
References: <581727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581727/commits/0cace6a691498bdaa63683f9d89613b9f5d8f0af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xc/xcp/package.nix b/pkgs/by-name/xc/xcp/package.nix
index 0dddb9344de1..79cb072384a9 100644
--- a/pkgs/by-name/xc/xcp/package.nix
+++ b/pkgs/by-name/xc/xcp/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "xcp";
-  version = "0.24.8";
+  version = "0.24.9";
 
   src = fetchFromGitHub {
     owner = "tarka";
     repo = "xcp";
     tag = "xcp-v${finalAttrs.version}";
-    hash = "sha256-OuwzgtMQMQcWhQnwD1Ow2fsT0yhl+DVGkqoebe2osf8=";
+    hash = "sha256-wTQMaMepYa8mr0I9oXeIDIV4TYhwZTECR5VsWpdmrxA=";
   };
 
-  cargoHash = "sha256-8WRiHHMvYwwx7AxuovGjnn83AxIAJK0T86b2WCOtGuw=";
+  cargoHash = "sha256-WSUbRn+OJ6bs7G08ntOSXF/Hk8DydI4Hu5qb9eLECHg=";
 
   nativeBuildInputs = [ installShellFiles ];
 
