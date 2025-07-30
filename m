From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lipo-go: 0.10.0 -> 0.9.4
Date: Wed, 30 Jul 2025 03:12:55 +0000
Message-ID: <429511.patch.f7075282d39b@nixpkgs.nixlore.dev>
In-Reply-To: <429511@nixpkgs.nixlore.dev>
References: <429511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429511/commits/f7075282d39b6d2bb66ee3b8c38a42ee8ca7c690
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lipo-go/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lipo-go/package.nix b/pkgs/by-name/li/lipo-go/package.nix
index 3375419968d6..9cd2f39010c9 100644
--- a/pkgs/by-name/li/lipo-go/package.nix
+++ b/pkgs/by-name/li/lipo-go/package.nix
@@ -8,13 +8,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "lipo-go";
-  version = "0.10.0";
+  version = "0.9.4";
 
   src = fetchFromGitHub {
     owner = "konoui";
     repo = "lipo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V1KlgCNKvxnY/B8cmiWFdXzHH6k6VmhNMIta3nckXtA=";
+    hash = "sha256-WLk6heSnXZjZ6PZWEiUXxx8M5t8EgjpEsTRLeCTzcr8=";
   };
   vendorHash = "sha256-7M6CRxJd4fgYQLJDkNa3ds3f7jOp3dyloOZtwMtCBQk=";
 
