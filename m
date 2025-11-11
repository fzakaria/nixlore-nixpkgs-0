From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] saldo: 0.8.2 -> 0.8.3
Date: Tue, 11 Nov 2025 19:10:56 +0000
Message-ID: <460743.patch.f972fc5bb057@nixpkgs.nixlore.dev>
In-Reply-To: <460743@nixpkgs.nixlore.dev>
References: <460743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460743/commits/f972fc5bb057b94a66ef13e04bf3a52914cac08d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saldo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/saldo/package.nix b/pkgs/by-name/sa/saldo/package.nix
index 62ba9c63a8ad..05b55a42914f 100644
--- a/pkgs/by-name/sa/saldo/package.nix
+++ b/pkgs/by-name/sa/saldo/package.nix
@@ -20,14 +20,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "saldo";
-  version = "0.8.2";
+  version = "0.8.3";
   pyproject = false;
 
   src = fetchFromGitLab {
     owner = "tabos";
     repo = "saldo";
     tag = version;
-    hash = "sha256-B1+lod6IJfSWDsMobXw5QMP3L7fin4Nub9DNfpVulzo=";
+    hash = "sha256-ItdEse9ab5spvxcWn1FTAl7ppfjohRr0CXI4ImiSe+g=";
   };
 
   postPatch = ''
