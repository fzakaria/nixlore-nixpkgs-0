From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] eden.nx_tzdb: update source
Date: Sat, 21 Mar 2026 14:26:39 +0000
Message-ID: <501957.patch.cfcb985d5264@nixpkgs.nixlore.dev>
In-Reply-To: <501957@nixpkgs.nixlore.dev>
References: <501957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501957/commits/cfcb985d52648de885623bf1566f50f72e94043f
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/ed/eden/nx_tzdb.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/eden/nx_tzdb.nix b/pkgs/by-name/ed/eden/nx_tzdb.nix
index 9c47643448dc..db1c6f8ad4fb 100644
--- a/pkgs/by-name/ed/eden/nx_tzdb.nix
+++ b/pkgs/by-name/ed/eden/nx_tzdb.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "230326";
 
   src = fetchFromGitea {
-    domain = "git.crueter.xyz";
-    owner = "misc";
+    domain = "git.eden-emu.dev";
+    owner = "eden-emu";
     repo = "tzdb_to_nx";
     tag = finalAttrs.version;
     hash = "sha256-koz7C63oHVfrhrf9lfdUqw6idJWi21XRKQnb5PdoEb4=";
