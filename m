From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/7]_factor:_capitalize_=E2=80=9CUsage=E2=80=9D_as_is_cu?= =?utf-8?q?stomary?=
Date: Fri, 12 Jun 2026 21:02:49 +0000
Message-ID: <531149.patch.deb21531c8a4@nixpkgs.nixlore.dev>
In-Reply-To: <531149@nixpkgs.nixlore.dev>
References: <531149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531149/commits/deb21531c8a46eb326eebf07904d3223d894e223
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 59d0bc1cf90c3ba767e3c4b533e0f7cb3c046f99)
---
 .../development/compilers/factor-lang/mk-factor-application.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/factor-lang/mk-factor-application.nix b/pkgs/development/compilers/factor-lang/mk-factor-application.nix
index eb2fad57c70a..c68f24018ab8 100644
--- a/pkgs/development/compilers/factor-lang/mk-factor-application.nix
+++ b/pkgs/development/compilers/factor-lang/mk-factor-application.nix
@@ -54,7 +54,7 @@ in
               first2 deploy-vocab
           ] [
               drop
-              "usage: deploy-me <PATH-TO-VOCAB> <TARGET-DIR>" print
+              "Usage: deploy-me <PATH-TO-VOCAB> <TARGET-DIR>" print
               nl
           ] if ;
 
