From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whistle: 2.10.14 -> 2.10.15
Date: Mon, 23 Nov 2026 15:49:30 +0000
Message-ID: <592165.patch.fe7a166f8ea4@nixpkgs.nixlore.dev>
In-Reply-To: <592165@nixpkgs.nixlore.dev>
References: <592165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592165/commits/fe7a166f8ea45347b03b430ac9a90a29ef2f436f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whistle/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wh/whistle/package.nix b/pkgs/by-name/wh/whistle/package.nix
index a7a03a06fa46..89f5e55d9a9a 100644
--- a/pkgs/by-name/wh/whistle/package.nix
+++ b/pkgs/by-name/wh/whistle/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "whistle";
-  version = "2.10.14";
+  version = "2.10.15";
 
   src = fetchFromGitHub {
     owner = "avwo";
     repo = "whistle";
     rev = "v${version}";
-    hash = "sha256-B45QijfX9LWsaX7OlhumyHj/QBNpers/KQEYvR4SjZQ=";
+    hash = "sha256-lI7I6CqMV1A7LF1XoNYTGoameLQxuIpS+tyivf99y5M=";
   };
 
-  npmDepsHash = "sha256-rNY3dyjcOTrHHAylHZDOnZCUbDSOsfM8uGV+jx5NEl4=";
+  npmDepsHash = "sha256-MP4aqrU37hy3GQ1y0ObzJosi+/P7/5tYELXMeSVqTe4=";
 
   dontNpmBuild = true;
 
