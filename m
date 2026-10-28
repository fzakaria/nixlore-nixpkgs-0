From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.model-signing: update dependencies
Date: Wed, 28 Oct 2026 17:14:50 +0000
Message-ID: <580140.patch.ec108e3a47dc@nixpkgs.nixlore.dev>
In-Reply-To: <580140@nixpkgs.nixlore.dev>
References: <580140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580140/commits/ec108e3a47dc0839baef21a938231eadbc2844df
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/model-signing/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/model-signing/default.nix b/pkgs/development/python-modules/model-signing/default.nix
index 40204283a06d..54de58e2bd79 100644
--- a/pkgs/development/python-modules/model-signing/default.nix
+++ b/pkgs/development/python-modules/model-signing/default.nix
@@ -12,6 +12,8 @@
   click,
   cryptography,
   in-toto-attestation,
+  pyopenssl,
+  rfc3161-client,
   sigstore,
   sigstore-models,
   typing-extensions,
@@ -52,6 +54,8 @@ buildPythonPackage rec {
     click
     cryptography
     in-toto-attestation
+    pyopenssl
+    rfc3161-client
     sigstore
     sigstore-models
     typing-extensions
