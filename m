From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/36] rPackages.fastgeojson: fix build
Date: Fri, 13 Feb 2026 06:13:22 +0000
Message-ID: <490019.patch.29a6b40f1eaf@nixpkgs.nixlore.dev>
In-Reply-To: <490019@nixpkgs.nixlore.dev>
References: <490019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490019/commits/29a6b40f1eaf9b94de9d21363138a2793b8c34ce
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index f9d1a61645bf..b4fdff907826 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -443,6 +443,10 @@ let
       cargo
       rustc
     ];
+    fastgeojson = with pkgs; [
+      cargo
+      rustc
+    ];
     audio = [ pkgs.portaudio ];
     BayesChange = [ pkgs.gsl ];
     BayesSAE = [ pkgs.gsl ];
