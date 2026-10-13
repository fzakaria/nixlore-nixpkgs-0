From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] json-home-client: Fix typo
Date: Tue, 13 Oct 2026 11:34:13 +0000
Message-ID: <573568.patch.48b59ed9ab5e@nixpkgs.nixlore.dev>
In-Reply-To: <573568@nixpkgs.nixlore.dev>
References: <573568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573568/commits/48b59ed9ab5e8f7ceb82fd294c021070fad9addf
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/development/python-modules/json-home-client/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/json-home-client/default.nix b/pkgs/development/python-modules/json-home-client/default.nix
index 849b2a0398b1..5ac0be86af91 100644
--- a/pkgs/development/python-modules/json-home-client/default.nix
+++ b/pkgs/development/python-modules/json-home-client/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  dependenceis = [
+  dependencies = [
     typing-extensions
     uri-template
   ];
