From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] salut: fix version scheme
Date: Mon, 20 Jul 2026 11:28:42 +0000
Message-ID: <543822.patch.f153057e2a7e@nixpkgs.nixlore.dev>
In-Reply-To: <543822@nixpkgs.nixlore.dev>
References: <543822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543822/commits/f153057e2a7e26b577dc805f2ef85a3ffee73c9b
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fix version scheme (#541820)
---
 pkgs/by-name/sa/salut/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sa/salut/package.nix b/pkgs/by-name/sa/salut/package.nix
index 39384a43b24c..1287fae14b08 100644
--- a/pkgs/by-name/sa/salut/package.nix
+++ b/pkgs/by-name/sa/salut/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage {
   pname = "salut";
-  version = "unstable-2022-12-17";
+  version = "3.0.1-unstable-2022-12-17";
 
   src = fetchFromGitLab {
     owner = "snakedye";
