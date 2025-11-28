From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] python3Packages.qiskit-nature: mark as broken
Date: Fri, 28 Nov 2025 13:32:18 +0000
Message-ID: <465944.patch.c536a2018d41@nixpkgs.nixlore.dev>
In-Reply-To: <465944@nixpkgs.nixlore.dev>
References: <465944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465944/commits/c536a2018d418020f481369274fd3563ebfd4ad3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a77233c7aea6b3562ba664d366388e960e09cbba)
---
 pkgs/development/python-modules/qiskit-nature/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/qiskit-nature/default.nix b/pkgs/development/python-modules/qiskit-nature/default.nix
index a0530e1c5d69..46596f4a9834 100644
--- a/pkgs/development/python-modules/qiskit-nature/default.nix
+++ b/pkgs/development/python-modules/qiskit-nature/default.nix
@@ -67,6 +67,8 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
+    # broken because it depends on qiskit-algorithms which is not yet packaged in nixpkgs
+    broken = true;
     description = "Software for developing quantum computing programs";
     homepage = "https://qiskit.org";
     downloadPage = "https://github.com/QISKit/qiskit-nature/releases";
