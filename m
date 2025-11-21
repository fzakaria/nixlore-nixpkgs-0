From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datalad-gooey: unstable-2024-02-20 -> 0.2.0
Date: Fri, 21 Nov 2025 07:45:49 +0000
Message-ID: <463673.patch.1ba2f5bf9c01@nixpkgs.nixlore.dev>
In-Reply-To: <463673@nixpkgs.nixlore.dev>
References: <463673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463673/commits/1ba2f5bf9c015a04571ffd14920d4f7358a96a19
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datalad-gooey/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/datalad-gooey/default.nix b/pkgs/development/python-modules/datalad-gooey/default.nix
index aa3fbd19957e..091f82ba47df 100644
--- a/pkgs/development/python-modules/datalad-gooey/default.nix
+++ b/pkgs/development/python-modules/datalad-gooey/default.nix
@@ -17,7 +17,7 @@
 buildPythonPackage {
   pname = "datalad-gooey";
   # many bug fixes on `master` but no new release
-  version = "unstable-2024-02-20";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
