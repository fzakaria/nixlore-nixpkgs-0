From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.icoextract: 0.3.0 -> 0.3.1
Date: Fri, 23 Oct 2026 13:04:30 +0000
Message-ID: <577850.patch.8f9ac688328f@nixpkgs.nixlore.dev>
In-Reply-To: <577850@nixpkgs.nixlore.dev>
References: <577850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577850/commits/8f9ac688328f39bfd1b034d7964e9b48b8fb190f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icoextract/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ic/icoextract/package.nix b/pkgs/by-name/ic/icoextract/package.nix
index 0caa4544c881..f3ef1cb864ad 100644
--- a/pkgs/by-name/ic/icoextract/package.nix
+++ b/pkgs/by-name/ic/icoextract/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "icoextract";
-  version = "0.3.0";
+  version = "0.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jlu5";
     repo = "icoextract";
     rev = finalAttrs.version;
-    hash = "sha256-uesnYwv1ig7cnakWpH7MKeN6cfjasxVYLHs1JYG0Tss=";
+    hash = "sha256-c10k5GQ28N+MUb4qYjQr4hG/EUHYN7hX441b1QQa2to=";
   };
 
   build-system = with python3Packages; [ setuptools ];
