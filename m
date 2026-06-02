From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluxboxlauncher: 0.2.3 -> primtux-0.3.3
Date: Tue, 02 Jun 2026 07:49:43 +0000
Message-ID: <527040.patch.1885db9165dc@nixpkgs.nixlore.dev>
In-Reply-To: <527040@nixpkgs.nixlore.dev>
References: <527040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527040/commits/1885db9165dc36844ad0cd070aebd49672e27b10
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluxboxlauncher/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/fluxboxlauncher/package.nix b/pkgs/by-name/fl/fluxboxlauncher/package.nix
index 0713868a3518..70d6da9a22fd 100644
--- a/pkgs/by-name/fl/fluxboxlauncher/package.nix
+++ b/pkgs/by-name/fl/fluxboxlauncher/package.nix
@@ -15,7 +15,7 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "fluxboxlauncher";
-  version = "0.2.3";
+  version = "primtux-0.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
