From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.marqo: set pname
Date: Sun, 01 Feb 2026 22:54:36 +0000
Message-ID: <486073.patch.0c04a3358b2e@nixpkgs.nixlore.dev>
In-Reply-To: <486073@nixpkgs.nixlore.dev>
References: <486073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486073/commits/0c04a3358b2ea36fe60e02abb681282d6f314e99
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/marqo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/marqo/default.nix b/pkgs/development/python-modules/marqo/default.nix
index a23240eeabf9..b0cfd9e454b5 100644
--- a/pkgs/development/python-modules/marqo/default.nix
+++ b/pkgs/development/python-modules/marqo/default.nix
@@ -12,7 +12,7 @@
 }:
 
 buildPythonPackage rec {
-  name = "marqo";
+  pname = "marqo";
   version = "3.12.0";
   pyproject = true;
 
