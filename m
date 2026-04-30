From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel-kazel: 0.2.5 -> 0.2.6
Date: Thu, 30 Apr 2026 16:12:36 +0000
Message-ID: <515102.patch.1c22909ccb58@nixpkgs.nixlore.dev>
In-Reply-To: <515102@nixpkgs.nixlore.dev>
References: <515102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515102/commits/1c22909ccb587584f5322326b332c3f3afee0ec2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bazel-kazel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/bazel-kazel/package.nix b/pkgs/by-name/ba/bazel-kazel/package.nix
index 0efa09dcf4bd..81c469bb0993 100644
--- a/pkgs/by-name/ba/bazel-kazel/package.nix
+++ b/pkgs/by-name/ba/bazel-kazel/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "bazel-kazel";
-  version = "0.2.5";
+  version = "0.2.6";
 
   src = fetchFromGitHub {
     owner = "kubernetes";
     repo = "repo-infra";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-Y9VOlFrFmJQCQuwf3UztHGuJqmq/lSibTbI3oGjtNuE=";
+    sha256 = "sha256-m3DoReEtgkRaAfj6fcPFBaUgng4E4wFLU2Lsaug46PU=";
   };
 
   vendorHash = "sha256-1+7Mx1Zh1WolqTpWNe560PRzRYaWVUVLvNvUOysaW5I=";
