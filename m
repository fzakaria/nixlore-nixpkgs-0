From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jsongrep: 0.8.1 -> 0.9.0
Date: Sun, 19 Apr 2026 21:53:27 +0000
Message-ID: <511574.patch.eb9391d98ad1@nixpkgs.nixlore.dev>
In-Reply-To: <511574@nixpkgs.nixlore.dev>
References: <511574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511574/commits/eb9391d98ad15947413a457f57ad4754f650b826
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jsongrep/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/js/jsongrep/package.nix b/pkgs/by-name/js/jsongrep/package.nix
index 3f2b6bd2d40f..fc52618785bb 100644
--- a/pkgs/by-name/js/jsongrep/package.nix
+++ b/pkgs/by-name/js/jsongrep/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jsongrep";
-  version = "0.8.1";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "micahkepe";
     repo = "jsongrep";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A4cBHIRXmjpRSJtUNNPGOfSOFQG4om5QFa9xw4MeYj8=";
+    hash = "sha256-rDt4jtrC+KuPKdEoReVWW8R9/sKBnalnRuB4bj1tzas=";
   };
 
-  cargoHash = "sha256-RQLMQ2jEtqh7km4FWhBaWuw9QY4B4O50DbPdBO+hcW4=";
+  cargoHash = "sha256-VJ8ZB3oVppMRsSvpVOF1SIvOtI0rcS8elJEweoum/lY=";
 
   nativeBuildInputs = [ installShellFiles ];
 
