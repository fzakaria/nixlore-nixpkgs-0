From: "Dan Callaghan" <djc@djc.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.axisregistry: point at Github release changelogs
Date: Tue, 28 Apr 2026 08:36:18 +0000
Message-ID: <514354.patch.710c6b402b93@nixpkgs.nixlore.dev>
In-Reply-To: <514354@nixpkgs.nixlore.dev>
References: <514354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514354/commits/710c6b402b936887fcd9889ee88d97f614db228d
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream removed CHANGELOG.md in:
https://github.com/googlefonts/axisregistry/commit/cf69ce2ccf
They are publishing changelogs on the Github releases instead.

Relates to #514132.
---
 pkgs/development/python-modules/axisregistry/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/axisregistry/default.nix b/pkgs/development/python-modules/axisregistry/default.nix
index fb955db78325..823d92eded58 100644
--- a/pkgs/development/python-modules/axisregistry/default.nix
+++ b/pkgs/development/python-modules/axisregistry/default.nix
@@ -42,7 +42,7 @@ buildPythonPackage rec {
   meta = {
     description = "Google Fonts registry of OpenType variation axis tags";
     homepage = "https://github.com/googlefonts/axisregistry";
-    changelog = "https://github.com/googlefonts/axisregistry/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/googlefonts/axisregistry/releases/tag/v${version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       danc86
