From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toolong: 1.5.0 -> 1.4.0
Date: Tue, 21 Oct 2025 11:53:47 +0000
Message-ID: <454182.patch.ad335f2bae0e@nixpkgs.nixlore.dev>
In-Reply-To: <454182@nixpkgs.nixlore.dev>
References: <454182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454182/commits/ad335f2bae0eb053995cc9090d7796ed81e98863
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
