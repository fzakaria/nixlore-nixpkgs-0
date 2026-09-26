From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: fix version
Date: Sat, 26 Sep 2026 23:30:16 +0000
Message-ID: <567278.patch.a9058c08f4e4@nixpkgs.nixlore.dev>
In-Reply-To: <567278@nixpkgs.nixlore.dev>
References: <567278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567278/commits/a9058c08f4e43db5dc6fad7fe49b238d963c6acd
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index 14674bc91f38..abc25b097da8 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -60,7 +60,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "models-dev";
-  version = "sdk-v0.0.5-unstable-2026-10-02";
+  version = "0.0.5-unstable-2026-10-02";
 
   __structuredAttrs = true;
   strictDeps = true;
