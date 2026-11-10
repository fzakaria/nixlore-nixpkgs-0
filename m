From: "xqtc" <tila@heroin.trade>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ziglint: 0.8.0 -> 0.8.1
Date: Tue, 10 Nov 2026 17:13:41 +0000
Message-ID: <586263.patch.4c3b1357a4d7@nixpkgs.nixlore.dev>
In-Reply-To: <586263@nixpkgs.nixlore.dev>
References: <586263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586263/commits/4c3b1357a4d76eac6d052dfeaf4db0b26085ac03
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0dd846b4bbb0f0444c2ec9ddaa6bdeb19b95bb6e)
---
 pkgs/by-name/zi/ziglint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zi/ziglint/package.nix b/pkgs/by-name/zi/ziglint/package.nix
index 6edba4406883..1fe56934cafd 100644
--- a/pkgs/by-name/zi/ziglint/package.nix
+++ b/pkgs/by-name/zi/ziglint/package.nix
@@ -11,13 +11,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ziglint";
-  version = "0.8.0";
+  version = "0.8.1";
 
   src = fetchFromGitHub {
     owner = "rockorager";
     repo = "ziglint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fSxmXLqtdqr6t8WFGs5hxGIQkkTAkdJezU8dFjs2X74=";
+    hash = "sha256-v2tKVu7sBOPwSFHtwfeCZMFkmTHJY3Qa5XAZoNcguZg=";
   };
 
   postPatch = ''
