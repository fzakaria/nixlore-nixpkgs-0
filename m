From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/52] md2gemini: switch to python3Packages set from python3.pkgs
Date: Mon, 27 Apr 2026 22:09:32 +0000
Message-ID: <514227.patch.3e451a75b77b@nixpkgs.nixlore.dev>
In-Reply-To: <514227@nixpkgs.nixlore.dev>
References: <514227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514227/commits/3e451a75b77b0d5b760d78b3eb8c35c7734208d0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index df0e6b9b430d..bf2792a11434 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2666,7 +2666,7 @@ with pkgs;
 
   m2r = with python3Packages; toPythonApplication m2r;
 
-  md2gemini = with python3.pkgs; toPythonApplication md2gemini;
+  md2gemini = with python3Packages; toPythonApplication md2gemini;
 
   mdcat = callPackage ../tools/text/mdcat {
     inherit (python3Packages) ansi2html;
