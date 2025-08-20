From: "b521f771d8991e6f1d8e65ae05a8d783" <177119872+b521f771d8991e6f1d8e65ae05a8d783@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Update default.nix
Date: Wed, 20 Aug 2025 09:05:26 +0000
Message-ID: <435206.patch.583aca3e7249@nixpkgs.nixlore.dev>
In-Reply-To: <435206@nixpkgs.nixlore.dev>
References: <435206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435206/commits/583aca3e72494600981993993e5aaebc1533087d
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index 0e4a70f870d5..10f493b0937c 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -9,8 +9,8 @@
   langCC ? true,
   langFortran ? false,
   langAda ? false,
-  langObjC ? stdenv.targetPlatform.isDarwin,
-  langObjCpp ? stdenv.targetPlatform.isDarwin,
+  langObjC ? true,
+  langObjCpp ? true,
   langD ? false,
   langGo ? false,
   reproducibleBuild ? true,
