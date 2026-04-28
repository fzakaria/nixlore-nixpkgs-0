From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/42] python313Packages.qiskit-nature: update changelog
Date: Tue, 28 Apr 2026 22:01:23 +0000
Message-ID: <514568.patch.a870d1342edf@nixpkgs.nixlore.dev>
In-Reply-To: <514568@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568/commits/a870d1342edffd060fb6ae4c1f4164ffc3ea266c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qiskit-nature/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/qiskit-nature/default.nix b/pkgs/development/python-modules/qiskit-nature/default.nix
index ca8d4f9f21f8..14fdd8849a60 100644
--- a/pkgs/development/python-modules/qiskit-nature/default.nix
+++ b/pkgs/development/python-modules/qiskit-nature/default.nix
@@ -69,7 +69,7 @@ buildPythonPackage rec {
     description = "Software for developing quantum computing programs";
     homepage = "https://qiskit.org";
     downloadPage = "https://github.com/QISKit/qiskit-nature/releases";
-    changelog = "https://qiskit.org/documentation/release_notes.html";
+    changelog = "https://quantum.cloud.ibm.com/docs/en/api/qiskit/release-notes";
     sourceProvenance = with lib.sourceTypes; [
       fromSource
       binaryNativeCode # drivers/gaussiand/gauopen/*.so
