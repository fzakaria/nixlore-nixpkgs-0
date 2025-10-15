From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toolong: 1.5.0 -> 1.4.0
Date: Wed, 15 Oct 2025 11:04:18 +0000
Message-ID: <452216.patch.61f00f4f9a0d@nixpkgs.nixlore.dev>
In-Reply-To: <452216@nixpkgs.nixlore.dev>
References: <452216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452216/commits/61f00f4f9a0d804f17bdd1af77df5970d1d1c234
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toolong/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/toolong/package.nix b/pkgs/by-name/to/toolong/package.nix
index ee68ea202a67..43124204e9bf 100644
--- a/pkgs/by-name/to/toolong/package.nix
+++ b/pkgs/by-name/to/toolong/package.nix
@@ -8,7 +8,7 @@
 
 python3Packages.buildPythonApplication {
   pname = "toolong";
-  version = "1.5.0";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
