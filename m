From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fosrl-pangolin: 1.9.4 -> 1.10.0
Date: Thu, 18 Sep 2025 01:33:05 +0000
Message-ID: <443927.patch.fde5e8a99bbe@nixpkgs.nixlore.dev>
In-Reply-To: <443927@nixpkgs.nixlore.dev>
References: <443927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443927/commits/fde5e8a99bbe4845f952afe20da41ef2835698c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fosrl-pangolin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
index 515986bf7a18..b373ee8fa708 100644
--- a/pkgs/by-name/fo/fosrl-pangolin/package.nix
+++ b/pkgs/by-name/fo/fosrl-pangolin/package.nix
@@ -28,16 +28,16 @@ in
 
 buildNpmPackage (finalAttrs: {
   pname = "pangolin";
-  version = "1.9.4";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "fosrl";
     repo = "pangolin";
     tag = finalAttrs.version;
-    hash = "sha256-2tTe8HlkTMHK6W+rLaiOKA/m4yLq63BQP5Pu+Jcxu88=";
+    hash = "sha256-KRvN7rR91Qf/V+mvCLciqJ55JAfuseMK2YSoZAkRt9U=";
   };
 
-  npmDepsHash = "sha256-K3G8t+RwG87Sc7zp/zQZNJmBgezk95bpUpHzqnVaThQ=";
+  npmDepsHash = "sha256-XMUvYNADAdNviHAD/EEZRLqddYvJjbYudCiGdRk393w=";
 
   nativeBuildInputs = [
     esbuild
