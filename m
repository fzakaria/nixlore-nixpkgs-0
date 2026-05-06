From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/38] drop! python3Packages.spacy-loggers: remove optional dependency on wandb
Date: Wed, 06 May 2026 22:22:40 +0000
Message-ID: <517462.patch.496f7e4e8cd0@nixpkgs.nixlore.dev>
In-Reply-To: <517462@nixpkgs.nixlore.dev>
References: <517462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517462/commits/496f7e4e8cd088eebb9dc0c8d379e692d10fae6f
X-GitHub-Login: riz0id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spacy-loggers/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/spacy-loggers/default.nix b/pkgs/development/python-modules/spacy-loggers/default.nix
index 6d26d06df22f..2e109b79e7d9 100644
--- a/pkgs/development/python-modules/spacy-loggers/default.nix
+++ b/pkgs/development/python-modules/spacy-loggers/default.nix
@@ -33,7 +33,6 @@ buildPythonPackage (finalAttrs: {
   ];
 
   dependencies = [
-    wandb
     wasabi
   ];
 
