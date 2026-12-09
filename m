From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datalad-gooey: 0.2.0-unstable-2024-02-20 -> 0.2.0
Date: Wed, 09 Dec 2026 15:33:12 +0000
Message-ID: <599883.patch.b7b436dd7667@nixpkgs.nixlore.dev>
In-Reply-To: <599883@nixpkgs.nixlore.dev>
References: <599883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599883/commits/b7b436dd7667647a2451fb47c762c639afbb5609
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datalad-gooey/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/datalad-gooey/default.nix b/pkgs/development/python-modules/datalad-gooey/default.nix
index b28858c30371..6069fdd509f4 100644
--- a/pkgs/development/python-modules/datalad-gooey/default.nix
+++ b/pkgs/development/python-modules/datalad-gooey/default.nix
@@ -18,7 +18,7 @@
 buildPythonPackage {
   pname = "datalad-gooey";
   # many bug fixes on `master` but no new release
-  version = "0.2.0-unstable-2024-02-20";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
