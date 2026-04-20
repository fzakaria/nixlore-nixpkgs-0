From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renode-unstable: 1.16.1-unstable-2026-04-12 -> 1.16.1-unstable-2026-04-20
Date: Mon, 20 Apr 2026 20:56:54 +0000
Message-ID: <511871.patch.0c1e7a3da2fc@nixpkgs.nixlore.dev>
In-Reply-To: <511871@nixpkgs.nixlore.dev>
References: <511871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511871/commits/0c1e7a3da2fcd57c38ad7193d7a114cea29a2e18
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renode-unstable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/renode-unstable/package.nix b/pkgs/by-name/re/renode-unstable/package.nix
index 15c6772e4c73..f8bf769d22a8 100644
--- a/pkgs/by-name/re/renode-unstable/package.nix
+++ b/pkgs/by-name/re/renode-unstable/package.nix
@@ -14,13 +14,13 @@ let
 in
 renode.overrideAttrs (old: rec {
   pname = "renode-unstable";
-  version = "1.16.1-unstable-2026-04-12";
+  version = "1.16.1-unstable-2026-04-20";
 
   src = fetchFromGitHub {
     owner = "renode";
     repo = "renode";
-    rev = "1ad93ffd5b0f2d67ff04f593de6318d12379d897";
-    hash = "sha256-MOCjxn4VB9uaq5UkHbZiGOdJDetUP816lnuPN0kXjTM=";
+    rev = "8fd79472e778216a6bbf5e40bf79ce54a76f7a7b";
+    hash = "sha256-e05IaXImpDWxxwmmI2o6YCnZ9Tp7wtP2Y7786AeoW40=";
     fetchSubmodules = true;
   };
 
