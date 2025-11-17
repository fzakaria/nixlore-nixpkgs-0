From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waymore: 6.5 -> 6.6
Date: Mon, 17 Nov 2025 01:45:05 +0000
Message-ID: <462436.patch.26c5eb35a23f@nixpkgs.nixlore.dev>
In-Reply-To: <462436@nixpkgs.nixlore.dev>
References: <462436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462436/commits/26c5eb35a23fb9a71087c67c35367529624e1b7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waymore/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/waymore/package.nix b/pkgs/by-name/wa/waymore/package.nix
index 7a4670514c67..d8f32b815444 100644
--- a/pkgs/by-name/wa/waymore/package.nix
+++ b/pkgs/by-name/wa/waymore/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "waymore";
-  version = "6.5";
+  version = "6.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "xnl-h4ck3r";
     repo = "waymore";
     tag = "v${version}";
-    hash = "sha256-3nvdbQydtnk/tod2WyJLAGKKjwTv6Z6JA7+qwqgp2o4=";
+    hash = "sha256-7dn6E0odOjDQbvY0d7pKtEDg7x0aZQH97/mujOpyHFQ=";
   };
 
   preBuild = ''
