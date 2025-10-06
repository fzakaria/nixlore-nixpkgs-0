From: "DuarteSJ" <ddduarte@sapo.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] linting
Date: Mon, 06 Oct 2025 20:33:02 +0000
Message-ID: <449244.patch.d21f2f2d6831@nixpkgs.nixlore.dev>
In-Reply-To: <449244@nixpkgs.nixlore.dev>
References: <449244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449244/commits/d21f2f2d68319c1b631a28d5a957156ba6085672
X-GitHub-Login: DuarteSJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qiskit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/qiskit/default.nix b/pkgs/development/python-modules/qiskit/default.nix
index 20cf9bc46233..9b563bad49c4 100644
--- a/pkgs/development/python-modules/qiskit/default.nix
+++ b/pkgs/development/python-modules/qiskit/default.nix
@@ -129,7 +129,7 @@ buildPythonPackage rec {
     downloadPage = "https://github.com/Qiskit/qiskit/releases";
     changelog = "https://docs.quantum.ibm.com/api/qiskit/release-notes/${lib.versions.majorMinor version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [];
+    maintainers = [ ];
     # Note: Building requires Rust toolchain due to native extensions
   };
 }
