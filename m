From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tldextract: 5.3.2 -> 5.4.0
Date: Tue, 06 Oct 2026 21:41:06 +0000
Message-ID: <571069.patch.445bb9ead143@nixpkgs.nixlore.dev>
In-Reply-To: <571069@nixpkgs.nixlore.dev>
References: <571069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571069/commits/445bb9ead14394320d34301308ad32b7c94d85df
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/john-kurkowski/tldextract/compare/5.3.2...5.4.0

Changelog: https://github.com/john-kurkowski/tldextract/blob/5.4.0/CHANGELOG.md
---
 pkgs/development/python-modules/tldextract/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tldextract/default.nix b/pkgs/development/python-modules/tldextract/default.nix
index 3061b199e7c6..51766a9d5e4e 100644
--- a/pkgs/development/python-modules/tldextract/default.nix
+++ b/pkgs/development/python-modules/tldextract/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tldextract";
-  version = "5.3.2";
+  version = "5.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "john-kurkowski";
     repo = "tldextract";
     tag = finalAttrs.version;
-    hash = "sha256-n5lwh1A57gpdTRpXx3TJ9qZwEEHGSb3Nm7U3TOPDsk4=";
+    hash = "sha256-gNunyZgj9KghNOSDgvdo+zNmhHEdXdeBJ7Z0j2bExcM=";
   };
 
   build-system = [
