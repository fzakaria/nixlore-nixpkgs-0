From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quast: switch to format=other to fix dist phase
Date: Fri, 08 May 2026 10:34:12 +0000
Message-ID: <518005.patch.253be3aa9308@nixpkgs.nixlore.dev>
In-Reply-To: <518005@nixpkgs.nixlore.dev>
References: <518005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518005/commits/253be3aa9308b2a646f887da59fcd5e224e02038
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quast/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qu/quast/package.nix b/pkgs/by-name/qu/quast/package.nix
index ffef7d3c0e83..84dbd28329b8 100644
--- a/pkgs/by-name/qu/quast/package.nix
+++ b/pkgs/by-name/qu/quast/package.nix
@@ -15,7 +15,7 @@ in
 pythonPackages.buildPythonApplication rec {
   pname = "quast";
   version = "5.3.0";
-  format = "setuptools";
+  format = "other";
 
   src = fetchurl {
     url = "https://github.com/ablab/quast/releases/download/quast_${version}/quast-${version}.tar.gz";
