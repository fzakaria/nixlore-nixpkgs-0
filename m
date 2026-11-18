From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pretix: 2026.9.1 -> 2026.9.2
Date: Wed, 18 Nov 2026 21:08:23 +0000
Message-ID: <590072.patch.f54e1f47f795@nixpkgs.nixlore.dev>
In-Reply-To: <590072@nixpkgs.nixlore.dev>
References: <590072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590072/commits/f54e1f47f7952d42d161a36b0db443523072659c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://pretix.eu/about/de/blog/20261117-release-2026-9-2-pretixscan-wordpress-widget/
https://github.com/pretix/pretix/compare/v2026.9.1...v2026.9.2

Fixes: CVE-2026-127138, CVE-2026-127139, CVE-2026-127140, CVE-2026-127174
---
 pkgs/by-name/pr/pretix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index fbbbe23d1c2d..3fd152355264 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -41,14 +41,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "pretix";
-  version = "2026.9.1";
+  version = "2026.9.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pretix";
     repo = "pretix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-v2g8Amp3CDqSRTRMGxBv8xmJQ4Jo+VklR5Xld6NlmRA=";
+    hash = "sha256-RrQw3gulU2kX7RogihQ/FjMb9fiQAvdSNcp8914HIZY=";
   };
 
   patches = [
