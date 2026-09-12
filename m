From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rush-parallel: 0.9.0 -> 0.11.0
Date: Sat, 12 Sep 2026 19:07:55 +0000
Message-ID: <562669.patch.be29fad873ac@nixpkgs.nixlore.dev>
In-Reply-To: <562669@nixpkgs.nixlore.dev>
References: <562669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562669/commits/be29fad873ac1fd6006c04f8df0e190f23d4709c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rush-parallel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rush-parallel/package.nix b/pkgs/by-name/ru/rush-parallel/package.nix
index 842a7bc1083b..87478c7c56d7 100644
--- a/pkgs/by-name/ru/rush-parallel/package.nix
+++ b/pkgs/by-name/ru/rush-parallel/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "rush-parallel";
-  version = "0.9.0";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "shenwei356";
     repo = "rush";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-K1DKwG22anoiLBSFC2S5WJkY0tFozTwbHZx9PNCGJLA=";
+    hash = "sha256-T0uR/RPz/E8JlBnW5hTCSK/fRWC8YSptxt0rzaS/Dfo=";
   };
 
-  vendorHash = "sha256-1q5qD496PfK/4LnVI6FWuHorg8EseqodAM7NCB03Lt8=";
+  vendorHash = "sha256-EnVmzHxalg6CnmNyLFklS5eYE+Yo4fQnmkyLECcuZqQ=";
 
   ldflags = [
     "-s"
