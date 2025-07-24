From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-encryption-sdk-cli: relax aws-encryption-sdk
Date: Thu, 24 Jul 2025 21:53:16 +0000
Message-ID: <428166.patch.842eedc5bc08@nixpkgs.nixlore.dev>
In-Reply-To: <428166@nixpkgs.nixlore.dev>
References: <428166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428166/commits/842eedc5bc08a49d1270c77f1f91927fff8ce5c8
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-encryption-sdk-cli/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/aw/aws-encryption-sdk-cli/package.nix b/pkgs/by-name/aw/aws-encryption-sdk-cli/package.nix
index fd486d0344d4..dce0c6a561c0 100644
--- a/pkgs/by-name/aw/aws-encryption-sdk-cli/package.nix
+++ b/pkgs/by-name/aw/aws-encryption-sdk-cli/package.nix
@@ -34,6 +34,8 @@ localPython.pkgs.buildPythonApplication rec {
     hash = "sha256-gORrscY+Bgmz2FrKdSBd56jP0yuEklytMeA3wr8tTZU=";
   };
 
+  pythonRelaxDeps = [ "aws-encryption-sdk" ];
+
   build-system = with localPython.pkgs; [
     setuptools
   ];
