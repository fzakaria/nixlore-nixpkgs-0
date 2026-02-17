From: "CactiChameleon9" <51231053+CactiChameleon9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pingu: 0.0.6 -> 0.0.7
Date: Tue, 17 Feb 2026 19:05:43 +0000
Message-ID: <491469.patch.10b4ac0146d5@nixpkgs.nixlore.dev>
In-Reply-To: <491469@nixpkgs.nixlore.dev>
References: <491469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491469/commits/10b4ac0146d55ce162e2cbf2c830ec64335b4c56
X-GitHub-Login: CactiChameleon9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pingu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pingu/package.nix b/pkgs/by-name/pi/pingu/package.nix
index d835fc833d0c..46411cd3ad82 100644
--- a/pkgs/by-name/pi/pingu/package.nix
+++ b/pkgs/by-name/pi/pingu/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "pingu";
-  version = "0.0.6";
+  version = "0.0.7";
 
   src = fetchFromGitHub {
     owner = "CactiChameleon9";
     repo = "pingu";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-pXC/y+piLhSWIcJ1/+UaC3sjHPKG3XvTuHzWENsXME0=";
+    sha256 = "sha256-KiJRr06N5zOq2vov+iKf5omrzxORxIUaEjM+rXfaoR0=";
     # Get values that require us to use git, then delete .git
     leaveDotGit = true;
     postFetch = ''
@@ -22,7 +22,7 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-8d0pKweumnJH49HSBCfEF8cwEXLGMAk2WbhS10T/Cmc=";
+  vendorHash = "sha256-+2YyJo4RFJXTt7foDrEoLeCcbkRqQ+boFaKioUtcZsM=";
   ldflags = [
     "-w"
     "-s"
