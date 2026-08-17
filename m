From: "UwU 420" <164377175+uwu-420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] opencloud: 7.2.0 -> 7.2.3
Date: Mon, 17 Aug 2026 10:55:53 +0000
Message-ID: <553618.patch.4d893bd8ffdf@nixpkgs.nixlore.dev>
In-Reply-To: <553618@nixpkgs.nixlore.dev>
References: <553618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553618/commits/4d893bd8ffdfacc438e053e936e2f8426ca81cc5
X-GitHub-Login: uwu-420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/opencloud-eu/opencloud/compare/v7.2.0...v7.2.3

Changelog: https://github.com/opencloud-eu/opencloud/blob/v7.2.3/CHANGELOG.md

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/op/opencloud/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opencloud/package.nix b/pkgs/by-name/op/opencloud/package.nix
index 983299455638..f28d1cb2e764 100644
--- a/pkgs/by-name/op/opencloud/package.nix
+++ b/pkgs/by-name/op/opencloud/package.nix
@@ -28,13 +28,13 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "opencloud";
-  version = "7.2.0";
+  version = "7.2.3";
 
   src = fetchFromGitHub {
     owner = "opencloud-eu";
     repo = "opencloud";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GAoDEXk7sBN7N0V/msi/fcJS72RqqlF6Qb5B9hArmvk=";
+    hash = "sha256-5wmXBLO6wmlBRu0FWDGMzFipRSARyK2LED1BR0Vwnt0=";
   };
 
   postPatch = ''
