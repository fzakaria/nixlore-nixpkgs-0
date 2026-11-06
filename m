From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ytdl-sub: 2026.08.26.post1 -> 2026.11.01
Date: Fri, 06 Nov 2026 11:40:16 +0000
Message-ID: <583980.patch.00b8ba504171@nixpkgs.nixlore.dev>
In-Reply-To: <583980@nixpkgs.nixlore.dev>
References: <583980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583980/commits/00b8ba50417155504a04363aa7ae4d6b6b3bfe71
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/ytdl-sub/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yt/ytdl-sub/package.nix b/pkgs/by-name/yt/ytdl-sub/package.nix
index f7efdbd05a4f..771f10d0b079 100644
--- a/pkgs/by-name/yt/ytdl-sub/package.nix
+++ b/pkgs/by-name/yt/ytdl-sub/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "ytdl-sub";
-  version = "2026.08.26.post1";
+  version = "2026.11.01";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jmbannon";
     repo = "ytdl-sub";
     tag = finalAttrs.version;
-    hash = "sha256-5G6t78BTm1qT69PpDEH4rs+gABBWycI4MXlZBrZk7vY=";
+    hash = "sha256-sZ8cTQbrvO9yPwRoUO4uv1IxgP/n13AwKFLjFgpAVCo=";
   };
 
   postPatch = ''
