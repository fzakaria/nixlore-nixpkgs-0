From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bpylist2: 4.1.1 -> 3.0.3
Date: Tue, 09 Sep 2025 16:32:58 +0000
Message-ID: <441504.patch.07a4166c9881@nixpkgs.nixlore.dev>
In-Reply-To: <441504@nixpkgs.nixlore.dev>
References: <441504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441504/commits/07a4166c9881b4a42e9ca4bf3acd14bb36188cdb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bpylist2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bpylist2/default.nix b/pkgs/development/python-modules/bpylist2/default.nix
index 7becd01e194b..dcb093fc2270 100644
--- a/pkgs/development/python-modules/bpylist2/default.nix
+++ b/pkgs/development/python-modules/bpylist2/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage {
   pname = "bpylist2";
-  version = "4.1.1";
+  version = "3.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
