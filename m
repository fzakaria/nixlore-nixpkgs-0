From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtoxcore: 0.2.23 -> 0.2.24
Date: Tue, 03 Nov 2026 16:54:31 +0000
Message-ID: <582748.patch.9d1d81222d20@nixpkgs.nixlore.dev>
In-Reply-To: <582748@nixpkgs.nixlore.dev>
References: <582748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582748/commits/9d1d81222d200ae23b994a33ba9b3269e297c561
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4bf818c4d1d4b6509cb4f9b296d68438ce77570a)
---
 pkgs/by-name/li/libtoxcore/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libtoxcore/package.nix b/pkgs/by-name/li/libtoxcore/package.nix
index ddd7252c0dae..bc7d68621357 100644
--- a/pkgs/by-name/li/libtoxcore/package.nix
+++ b/pkgs/by-name/li/libtoxcore/package.nix
@@ -17,13 +17,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libtoxcore";
-  version = "0.2.23";
+  version = "0.2.24";
 
   src = fetchFromGitHub {
     owner = "TokTok";
     repo = "c-toxcore";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yII4U+PCkQax7d2ZgTClK+mMypZhVPjEcKDdxHcBf6Y=";
+    hash = "sha256-ac0nwa8sjqq7XNs0fWVhDGe4Owaw6YX15SgSgSULOgE=";
     fetchSubmodules = true;
   };
 
