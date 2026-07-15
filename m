From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bean-add: fix version scheme
Date: Wed, 15 Jul 2026 23:37:59 +0000
Message-ID: <542405.patch.2f52c1f99122@nixpkgs.nixlore.dev>
In-Reply-To: <542405@nixpkgs.nixlore.dev>
References: <542405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542405/commits/2f52c1f991222d59d667f19889513e3aa78fc0ec
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/beancount/bean-add.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/beancount/bean-add.nix b/pkgs/applications/office/beancount/bean-add.nix
index e3e80e2cbef5..ca6203a771fd 100644
--- a/pkgs/applications/office/beancount/bean-add.nix
+++ b/pkgs/applications/office/beancount/bean-add.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation {
   pname = "bean-add";
-  version = "unstable-2018-01-08";
+  version = "0-unstable-2018-01-08";
 
   src = fetchFromGitHub {
     owner = "simon-v";
