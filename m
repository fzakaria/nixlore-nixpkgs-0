From: "Bob Bobber" <bobberb@half-done.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imapgoose: 0.5.0 -> 0.5.2
Date: Thu, 16 Apr 2026 00:41:12 +0000
Message-ID: <510453.patch.2088e6705766@nixpkgs.nixlore.dev>
In-Reply-To: <510453@nixpkgs.nixlore.dev>
References: <510453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510453/commits/2088e670576636c35b71c50042a7a2d365b6b558
X-GitHub-Login: bobberb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imapgoose/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/im/imapgoose/package.nix b/pkgs/by-name/im/imapgoose/package.nix
index 5598ebd4f351..5520c6289592 100644
--- a/pkgs/by-name/im/imapgoose/package.nix
+++ b/pkgs/by-name/im/imapgoose/package.nix
@@ -6,16 +6,16 @@
 }:
 buildGoModule rec {
   pname = "imapgoose";
-  version = "0.5.0";
+  version = "0.5.2";
 
   src = fetchFromSourcehut {
     owner = "~whynothugo";
     repo = "ImapGoose";
     tag = "v${version}";
-    hash = "sha256-H+6S+jAZT4jj1R8sJeLzFjyNkZqo0WlTLVfu1BH+RM4=";
+    hash = "sha256-OJ6qV3nZD1chLOG/LDn8fbf1R70Xnzo2Gx5/PYSPCAk=";
   };
 
-  vendorHash = "sha256-75dP0iB3Tu1GQfi9w+H1dgWHZh7X9FJOlsLbC3Baqjg=";
+  vendorHash = "sha256-PY6m92/8bzbYjkGvbNtL1W9sMayjPOyWVvJPwKAnLc8=";
 
   subPackages = [
     "cmd/imapgoose"
