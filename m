From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] python3Packages.sigstore: relax tuf
Date: Tue, 18 Aug 2026 19:12:16 +0000
Message-ID: <554025.patch.3cfd5c3114ff@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/3cfd5c3114ff05f98d65027cd45603404998e787
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sigstore/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/sigstore/default.nix b/pkgs/development/python-modules/sigstore/default.nix
index 365356b0dd8e..33c970b98fc6 100644
--- a/pkgs/development/python-modules/sigstore/default.nix
+++ b/pkgs/development/python-modules/sigstore/default.nix
@@ -54,6 +54,7 @@ buildPythonPackage (finalAttrs: {
     "cryptography"
     "rich"
     "sigstore-models"
+    "tuf"
   ];
 
   dependencies = [
