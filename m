From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] taplo: remove `with lib;`
Date: Tue, 04 Nov 2025 14:03:27 +0000
Message-ID: <458478.patch.92671b275b4d@nixpkgs.nixlore.dev>
In-Reply-To: <458478@nixpkgs.nixlore.dev>
References: <458478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458478/commits/92671b275b4d3f369abc1838856954dbb80cfdad
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taplo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/taplo/package.nix b/pkgs/by-name/ta/taplo/package.nix
index e93c892d6cbd..5380ba690547 100644
--- a/pkgs/by-name/ta/taplo/package.nix
+++ b/pkgs/by-name/ta/taplo/package.nix
@@ -45,10 +45,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
           --zsh <($out/bin/taplo completions zsh)
       '';
 
-  meta = with lib; {
+  meta = {
     description = "TOML toolkit written in Rust";
     homepage = "https://taplo.tamasfe.dev";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     maintainers = [ ];
     mainProgram = "taplo";
   };
