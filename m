From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cert-chain-resolver: 1.4.1 -> 1.4.2
Date: Tue, 01 Dec 2026 17:11:04 +0000
Message-ID: <596185.patch.d1d4e628caf3@nixpkgs.nixlore.dev>
In-Reply-To: <596185@nixpkgs.nixlore.dev>
References: <596185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596185/commits/d1d4e628caf37d6b4c3c331a8de6bf8a59dac511
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cert-chain-resolver/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cert-chain-resolver/default.nix b/pkgs/development/python-modules/cert-chain-resolver/default.nix
index a5aa6edc6f0e..07f52e145756 100644
--- a/pkgs/development/python-modules/cert-chain-resolver/default.nix
+++ b/pkgs/development/python-modules/cert-chain-resolver/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cert-chain-resolver";
-  version = "1.4.1";
+  version = "1.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rkoopmans";
     repo = "python-certificate-chain-resolver";
     tag = finalAttrs.version;
-    hash = "sha256-DWE+mR7EO5ohuRAR0WC40GBY7HpwXIpU0hhVUnWNRno=";
+    hash = "sha256-jmYiwYnOoljtZ8wIufiDnCa+Ooabpa5UC19Ey7bKhQA=";
   };
 
   build-system = [ setuptools ];
