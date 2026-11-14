From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omp: add back malix as maintainer
Date: Sat, 14 Nov 2026 15:00:10 +0000
Message-ID: <588218.patch.d429b1a9a8da@nixpkgs.nixlore.dev>
In-Reply-To: <588218@nixpkgs.nixlore.dev>
References: <588218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588218/commits/d429b1a9a8daa1dfc63318b2851f786552eb9753
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omp/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index b403e1bb7b5d..0f2cb1213a9d 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -227,7 +227,10 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/can1357/oh-my-pi/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     mainProgram = "omp";
-    maintainers = with lib.maintainers; [ adamcstephens ];
+    maintainers = with lib.maintainers; [
+      malix
+      adamcstephens
+    ];
     platforms = [
       "aarch64-darwin"
       "aarch64-linux"
