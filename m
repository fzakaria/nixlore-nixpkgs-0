From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci-edit: 51-unstable-2023-04-11 -> last_python_2
Date: Mon, 25 Aug 2025 17:56:55 +0000
Message-ID: <436830.patch.ea93681cdbb0@nixpkgs.nixlore.dev>
In-Reply-To: <436830@nixpkgs.nixlore.dev>
References: <436830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436830/commits/ea93681cdbb0a701405dbc17e776b1f7c95b04a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/ci-edit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ci/ci-edit/package.nix b/pkgs/by-name/ci/ci-edit/package.nix
index 02963c7e382c..58a84bd7bf0c 100644
--- a/pkgs/by-name/ci/ci-edit/package.nix
+++ b/pkgs/by-name/ci/ci-edit/package.nix
@@ -6,7 +6,7 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "ci-edit";
-  version = "51-unstable-2023-04-11";
+  version = "last_python_2";
   pyproject = true;
 
   src = fetchFromGitHub {
