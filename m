From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] greenbone-feed-sync: 25.2.0 -> 25.2.0-test-uv
Date: Tue, 05 May 2026 17:13:11 +0000
Message-ID: <516949.patch.1d27992654b3@nixpkgs.nixlore.dev>
In-Reply-To: <516949@nixpkgs.nixlore.dev>
References: <516949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516949/commits/1d27992654b31af425ce6bc24ba85bf98a0de84c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/greenbone-feed-sync/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/greenbone-feed-sync/package.nix b/pkgs/by-name/gr/greenbone-feed-sync/package.nix
index 44fd72a61297..7261de4d5310 100644
--- a/pkgs/by-name/gr/greenbone-feed-sync/package.nix
+++ b/pkgs/by-name/gr/greenbone-feed-sync/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "greenbone-feed-sync";
-  version = "25.2.0";
+  version = "25.2.0-test-uv";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "greenbone";
     repo = "greenbone-feed-sync";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lpbbAODk/uLg1nbSPj9Ico5/8klM5Fm5tyXeRQao7N8=";
+    hash = "sha256-cYXJiJvyNjdFpql7cBmeuZDqeubQH0N9MLm4sgxadC4=";
   };
 
   build-system = with python3.pkgs; [ poetry-core ];
