From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/52] beancount-black: switch to python3Packages set from python3.pkgs
Date: Mon, 27 Apr 2026 22:09:54 +0000
Message-ID: <514227.patch.88544c6e8caf@nixpkgs.nixlore.dev>
In-Reply-To: <514227@nixpkgs.nixlore.dev>
References: <514227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514227/commits/88544c6e8caf864311f25297946d635293b09d8f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d55e4dbfd255..9ccfb8f743b8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10823,7 +10823,7 @@ with pkgs;
 
   beancount_2 = with python3Packages; toPythonApplication beancount_2;
 
-  beancount-black = with python3.pkgs; toPythonApplication beancount-black;
+  beancount-black = with python3Packages; toPythonApplication beancount-black;
 
   beanhub-cli = with python3.pkgs; toPythonApplication beanhub-cli;
 
