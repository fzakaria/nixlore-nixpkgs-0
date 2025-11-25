From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mathematica: 14.2.1 -> 14.3.0
Date: Tue, 25 Nov 2025 11:27:45 +0000
Message-ID: <464902.patch.016d5b11edd0@nixpkgs.nixlore.dev>
In-Reply-To: <464902@nixpkgs.nixlore.dev>
References: <464902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464902/commits/016d5b11edd0e8593613dc53e395ed1e66de9e89
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://writings.stephenwolfram.com/2025/08/new-features-everywhere-launching-version-14-3-of-wolfram-language-mathematica/
(cherry picked from commit 79120803c6db4416dff32a04b5803ceb052b6867)
---
 pkgs/by-name/ma/mathematica/versions.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/ma/mathematica/versions.nix b/pkgs/by-name/ma/mathematica/versions.nix
index 32c2aab73c6a..339574ff5af5 100644
--- a/pkgs/by-name/ma/mathematica/versions.nix
+++ b/pkgs/by-name/ma/mathematica/versions.nix
@@ -8,6 +8,20 @@
 
 let
   versions = [
+    {
+      version = "14.3.0";
+      lang = "en";
+      language = "English";
+      sha256 = "sha256-F4Rl4xz3vso+N//Uz7ZXvh5CrM6nsKMQxrRR11o/aNA=";
+      installer = "Wolfram_14.3.0_LIN.sh";
+    }
+    {
+      version = "14.3.0";
+      lang = "en";
+      language = "English";
+      sha256 = "sha256-FvcXXijGOcuRA1UFyVvPIyR1YaK/qrkMpLxf+mz+A/c=";
+      installer = "Wolfram_14.3.0_LIN_Bndl.sh";
+    }
     {
       version = "14.2.1";
       lang = "en";
