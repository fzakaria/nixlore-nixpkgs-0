From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emptyFile: enable strictDeps, enable structuredAttrs
Date: Wed, 02 Sep 2026 11:35:56 +0000
Message-ID: <559110.patch.eb6e896f8d18@nixpkgs.nixlore.dev>
In-Reply-To: <559110@nixpkgs.nixlore.dev>
References: <559110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559110/commits/eb6e896f8d18f9d4112bcecb180e12de67e65f4f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 4f4b6a9e5911..c67e08648ca4 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -1086,6 +1086,8 @@ rec {
     outputHash = "sha256-d6xi4mKdjkX2JFicDIv5niSzpyI0m/Hnm8GGAIU04kY=";
     outputHashMode = "recursive";
     preferLocalBuild = true;
+    strictDeps = true;
+    __structuredAttrs = true;
   } "touch $out";
 
   # TODO: move docs to Nixpkgs manual
