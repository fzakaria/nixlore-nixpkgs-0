From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makejinja: 2.9.1 -> 2.9.2
Date: Thu, 12 Nov 2026 06:48:51 +0000
Message-ID: <587051.patch.5dfa89ab38f1@nixpkgs.nixlore.dev>
In-Reply-To: <587051@nixpkgs.nixlore.dev>
References: <587051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587051/commits/5dfa89ab38f1fc4b944bbb1163f57f1be37e7ae4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/makejinja/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/makejinja/package.nix b/pkgs/by-name/ma/makejinja/package.nix
index b6f75052c363..7113ae935964 100644
--- a/pkgs/by-name/ma/makejinja/package.nix
+++ b/pkgs/by-name/ma/makejinja/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "makejinja";
-  version = "2.9.1";
+  version = "2.9.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mirkolenz";
     repo = "makejinja";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V6Xa+akL2sQlfdbIzpm77El7jgeWuPXgVwNLfExutVA=";
+    hash = "sha256-JoatQev0eQ9pHZCDkxDQDwgxovalc0uHyP172UDBr5U=";
   };
 
   build-system = with python3Packages; [ uv-build ];
