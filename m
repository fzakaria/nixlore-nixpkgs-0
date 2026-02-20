From: "caverav" <camilo@fvv.cl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] semgrep: add caverav as maintainer
Date: Fri, 20 Feb 2026 15:09:17 +0000
Message-ID: <492489.patch.69fb0ee8b9f3@nixpkgs.nixlore.dev>
In-Reply-To: <492489@nixpkgs.nixlore.dev>
References: <492489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492489/commits/69fb0ee8b9f329da0fb446af9f483d97a59e8f8f
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/semgrep/common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/semgrep/common.nix b/pkgs/development/python-modules/semgrep/common.nix
index d77ec89cf6fe..65a674251561 100644
--- a/pkgs/development/python-modules/semgrep/common.nix
+++ b/pkgs/development/python-modules/semgrep/common.nix
@@ -57,6 +57,7 @@ rec {
     maintainers = with lib.maintainers; [
       jk
       ambroisie
+      caverav
     ];
   };
 }
