From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/42] python313Packages.qiskit: update changelog
Date: Tue, 28 Apr 2026 22:01:20 +0000
Message-ID: <514568.patch.1e577daad7f5@nixpkgs.nixlore.dev>
In-Reply-To: <514568@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568/commits/1e577daad7f551a4d3df2d4e5ab98705df862ec0
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qiskit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/qiskit/default.nix b/pkgs/development/python-modules/qiskit/default.nix
index 1ab91eaa020c..cbe187f67043 100644
--- a/pkgs/development/python-modules/qiskit/default.nix
+++ b/pkgs/development/python-modules/qiskit/default.nix
@@ -101,7 +101,7 @@ buildPythonPackage rec {
     '';
     homepage = "https://www.ibm.com/quantum/qiskit";
     downloadPage = "https://github.com/QISKit/qiskit/releases";
-    changelog = "https://docs.quantum.ibm.com/api/qiskit/release-notes";
+    changelog = "https://quantum.cloud.ibm.com/docs/en/api/qiskit/release-notes";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
