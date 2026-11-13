From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] saldo: 0.8.4 -> 0.9.2
Date: Fri, 13 Nov 2026 10:14:41 +0000
Message-ID: <587597.patch.88e233452571@nixpkgs.nixlore.dev>
In-Reply-To: <587597@nixpkgs.nixlore.dev>
References: <587597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587597/commits/88e233452571b560c6ad48583b1981a6d032988d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saldo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/saldo/package.nix b/pkgs/by-name/sa/saldo/package.nix
index ecee983a9bf4..4feaafe1c47e 100644
--- a/pkgs/by-name/sa/saldo/package.nix
+++ b/pkgs/by-name/sa/saldo/package.nix
@@ -20,14 +20,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "saldo";
-  version = "0.8.4";
+  version = "0.9.2";
   pyproject = false;
 
   src = fetchFromGitLab {
     owner = "tabos";
     repo = "saldo";
     tag = finalAttrs.version;
-    hash = "sha256-QOhHDbXq+QHq6XV/ejt5+Si1bXRZZxLjsRlWVw7Zsuk=";
+    hash = "sha256-YPzv+xqz3CFyHEgZwpkM1dss7Nyz7ojALEhB5yp8O4c=";
   };
 
   postPatch = ''
