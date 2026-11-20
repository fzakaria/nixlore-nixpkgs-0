From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zipline: 4.8.2 -> 4.8.4
Date: Fri, 20 Nov 2026 03:44:16 +0000
Message-ID: <590724.patch.02bbf5df7d07@nixpkgs.nixlore.dev>
In-Reply-To: <590724@nixpkgs.nixlore.dev>
References: <590724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590724/commits/02bbf5df7d073fa6e8db1e922ddf8963096a80fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zipline/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zi/zipline/package.nix b/pkgs/by-name/zi/zipline/package.nix
index a0de5f230a5f..8f2368b8c41d 100644
--- a/pkgs/by-name/zi/zipline/package.nix
+++ b/pkgs/by-name/zi/zipline/package.nix
@@ -30,13 +30,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zipline";
-  version = "4.8.2";
+  version = "4.8.4";
 
   src = fetchFromGitHub {
     owner = "diced";
     repo = "zipline";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Imc3EJXp+qpBVBbLBc8cHNG0LG4eCVt2l/4y/m2v4Bk=";
+    hash = "sha256-VVtLnqQmBXqPkrJaIbv90gLy9JRAd2vdeHv+uS0ESds=";
     leaveDotGit = true;
     postFetch = ''
       git -C $out rev-parse --short HEAD > $out/.git_head
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm';
     fetcherVersion = 3;
-    hash = "sha256-EQIkNxn04d8XstI2DUN4/lpdWBcfHED1O33RrCYmY5Q=";
+    hash = "sha256-IZMvzB5J61PQzIR8BZi3nXXp1WwAoS598b/VzSLS52I=";
   };
 
   buildInputs = [
