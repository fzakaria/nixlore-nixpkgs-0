From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python3Packages.qiskit-machine-learning: mark as broken
Date: Fri, 28 Nov 2025 13:32:16 +0000
Message-ID: <465944.patch.d4a1b45a1efb@nixpkgs.nixlore.dev>
In-Reply-To: <465944@nixpkgs.nixlore.dev>
References: <465944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465944/commits/d4a1b45a1efb4becc9a4818d5d755f6fbc8e0be4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Incompatible with qiskit >= 2.0.

(cherry picked from commit 27d5c0175fa157efa0f71786b188710b21763eec)
---
 .../python-modules/qiskit-machine-learning/default.nix           | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/qiskit-machine-learning/default.nix b/pkgs/development/python-modules/qiskit-machine-learning/default.nix
index d7f86997432d..5742c6d940aa 100644
--- a/pkgs/development/python-modules/qiskit-machine-learning/default.nix
+++ b/pkgs/development/python-modules/qiskit-machine-learning/default.nix
@@ -84,6 +84,7 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
+    broken = true; # incompatible with qiskit >= 2.0 (see https://github.com/Qiskit/qiskit-machine-learning/issues/934)
     description = "Software for developing quantum computing programs";
     homepage = "https://qiskit.org";
     downloadPage = "https://github.com/QISKit/qiskit-optimization/releases";
