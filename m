From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mock-django: 0.6.10 -> 0.6.9
Date: Mon, 01 Sep 2025 06:11:31 +0000
Message-ID: <439082.patch.a9b5ecfcf038@nixpkgs.nixlore.dev>
In-Reply-To: <439082@nixpkgs.nixlore.dev>
References: <439082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439082/commits/a9b5ecfcf0381a38fd0a0aef80faab179767db9c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mock-django/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mock-django/default.nix b/pkgs/development/python-modules/mock-django/default.nix
index 6101b1d71339..604142e96b9e 100644
--- a/pkgs/development/python-modules/mock-django/default.nix
+++ b/pkgs/development/python-modules/mock-django/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage {
   pname = "mock-django";
-  version = "0.6.10";
+  version = "0.6.9";
   pyproject = true;
 
   src = fetchFromGitHub {
