From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.torch: add LunNova to maintainers
Date: Sat, 01 Nov 2025 19:35:42 +0000
Message-ID: <457612.patch.0610e52b1084@nixpkgs.nixlore.dev>
In-Reply-To: <457612@nixpkgs.nixlore.dev>
References: <457612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457612/commits/0610e52b10842a9a3359858449c3af86ac65a570
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch/source/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index 660131cb53c5..960a5c2a109d 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -763,6 +763,7 @@ buildPythonPackage.override { inherit stdenv; } rec {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       GaetanLepage
+      LunNova # esp. for ROCm
       teh
       thoughtpolice
       tscholak
