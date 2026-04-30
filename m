From: "Freya Murphy" <freya@freyacat.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unofficial-homestuck-collection: 2.8.0 -> 2.8.1
Date: Thu, 30 Apr 2026 23:00:46 +0000
Message-ID: <515226.patch.2a9a94423a93@nixpkgs.nixlore.dev>
In-Reply-To: <515226@nixpkgs.nixlore.dev>
References: <515226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515226/commits/2a9a94423a930c5bf38e678be57c6e6346dddabf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3e317113b5b1c2ac59491b08ac3e3c40e958186f)
---
 pkgs/by-name/un/unofficial-homestuck-collection/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unofficial-homestuck-collection/package.nix b/pkgs/by-name/un/unofficial-homestuck-collection/package.nix
index a791d7313f37..4fc7ebe39741 100644
--- a/pkgs/by-name/un/unofficial-homestuck-collection/package.nix
+++ b/pkgs/by-name/un/unofficial-homestuck-collection/package.nix
@@ -14,13 +14,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "unofficial-homestuck-collection";
-  version = "2.8.0";
+  version = "2.8.1";
 
   src = fetchFromGitHub {
     owner = "GiovanH";
     repo = "unofficial-homestuck-collection";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JHVyg0QIjxPGXf9HsrquV6z6iRCSnw4nHxd+zhNS8H4=";
+    hash = "sha256-xG7pFJnQLsJDsC8e7PJ2lDWsN4p1NtqIgfwnpHBA0Yk=";
   };
 
   patches = [
