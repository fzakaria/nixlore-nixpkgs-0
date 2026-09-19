From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] ufmt: fix changelog url
Date: Sat, 19 Sep 2026 11:56:42 +0000
Message-ID: <564898.patch.5ac99ea8b8a1@nixpkgs.nixlore.dev>
In-Reply-To: <564898@nixpkgs.nixlore.dev>
References: <564898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564898/commits/5ac99ea8b8a1817078badab5fa8dc4f3f1cab7a3
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ufmt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ufmt/default.nix b/pkgs/development/python-modules/ufmt/default.nix
index 56a3d5e27653..39f2873acffe 100644
--- a/pkgs/development/python-modules/ufmt/default.nix
+++ b/pkgs/development/python-modules/ufmt/default.nix
@@ -66,7 +66,7 @@ buildPythonPackage rec {
   meta = {
     description = "Safe, atomic formatting with black and usort";
     homepage = "https://github.com/omnilib/ufmt";
-    changelog = "https://github.com/omnilib/ufmt/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/omnilib/ufmt/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "ufmt";
