From: "Dietrich Daroch" <Dietrich@Daroch.me>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_zenpower:_update_unstable-2025-12-20_=E2=86=92_0.2.?= =?utf-8?q?0?=
Date: Tue, 07 Jul 2026 16:45:56 +0000
Message-ID: <539330.patch.296456f1004c@nixpkgs.nixlore.dev>
In-Reply-To: <539330@nixpkgs.nixlore.dev>
References: <539330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539330/commits/296456f1004cbce123076b97300f321f193d2472
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran

```fish
nix-shell maintainers/scripts/update.nix \
  --argstr commit true \
  --argstr skip-prompt true \
  --argstr package linuxPackages.zenpower
```

It didn't result in a commit bump, but verifies the repo's new tag is being picked-up
---
 pkgs/os-specific/linux/zenpower/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/zenpower/default.nix b/pkgs/os-specific/linux/zenpower/default.nix
index 3f6111fbac06..4b6a4c3e3ad3 100644
--- a/pkgs/os-specific/linux/zenpower/default.nix
+++ b/pkgs/os-specific/linux/zenpower/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "zenpower";
-  version = "unstable-2025-12-20";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "AliEmreSenel";
     repo = "zenpower3";
     tag = "v${version}";
-    hash = "sha256-NvCBog1rAAjbhT9dMOjsmio6lVZ9h36XvOiE7znJdTo=";
+    hash = "sha256-ro40bIMPkM3rLraZaKqzB8a14zgldMIW4jSUr5GbELo=";
   };
 
   hardeningDisable = [ "pic" ];
