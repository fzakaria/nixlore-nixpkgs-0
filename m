From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/55] drop! python3Packages.spacy-loggers: remove optional dependency on wandb
Date: Tue, 22 Jul 2025 00:26:34 +0000
Message-ID: <427277.patch.8f4198d5e73d@nixpkgs.nixlore.dev>
In-Reply-To: <427277@nixpkgs.nixlore.dev>
References: <427277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427277/commits/8f4198d5e73dcbfae9a44470f63352842eafa4af
X-GitHub-Login: canberkkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spacy-loggers/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/spacy-loggers/default.nix b/pkgs/development/python-modules/spacy-loggers/default.nix
index fd791827d522..b327f6bae855 100644
--- a/pkgs/development/python-modules/spacy-loggers/default.nix
+++ b/pkgs/development/python-modules/spacy-loggers/default.nix
@@ -17,7 +17,6 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    wandb
     wasabi
   ];
 
