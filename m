From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] .editorconfig: nu scripts should have 4 spaces indent
Date: Mon, 08 Sep 2025 13:03:39 +0000
Message-ID: <441204.patch.83fbc34fb823@nixpkgs.nixlore.dev>
In-Reply-To: <441204@nixpkgs.nixlore.dev>
References: <441204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441204/commits/83fbc34fb823c53a25a9d253e876cddcce37a06b
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .editorconfig | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/.editorconfig b/.editorconfig
index 2d877d20b825..4064add28e9e 100644
--- a/.editorconfig
+++ b/.editorconfig
@@ -23,23 +23,16 @@ insert_final_newline = false
 
 # see https://nixos.org/nixpkgs/manual/#chap-conventions
 
-[*.{bash,css,js,json,lock,md,nix,pl,pm,py,rb,sh,xml}]
+[*.{bash,css,js,json,lock,md,nix,nu,pl,pm,py,rb,sh,xml}]
 indent_style = space
 
-# Match docbook files, set indent width of one
 [*.xml]
 indent_size = 1
 
-# Match json/lockfiles/markdown/nix/ruby files, set indent width of two
-[*.{js,json,lock,md,nix,rb}]
+[*.{bash,js,json,lock,md,nix,rb,sh}]
 indent_size = 2
 
-# Match all the Bash code in Nix files, set indent width of two
-[*.{bash,sh}]
-indent_size = 2
-
-# Match Perl and Python scripts, set indent width of four
-[*.{pl,pm,py}]
+[*.{nu,pl,pm,py}]
 indent_size = 4
 
 # Match gemfiles, set indent to spaces with width of two
