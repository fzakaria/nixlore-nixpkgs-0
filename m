From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/52] reptor: switch to python3Packages set from python3.pkgs
Date: Mon, 27 Apr 2026 22:09:34 +0000
Message-ID: <514227.patch.3df640ad9429@nixpkgs.nixlore.dev>
In-Reply-To: <514227@nixpkgs.nixlore.dev>
References: <514227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514227/commits/3df640ad9429e1534c4769e99e11c1863318d74e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7d90780d0486..14486aa99b8a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3224,7 +3224,7 @@ with pkgs;
 
   remote-exec = python3Packages.callPackage ../tools/misc/remote-exec { };
 
-  reptor = with python3.pkgs; toPythonApplication reptor;
+  reptor = with python3Packages; toPythonApplication reptor;
 
   rescuetime = libsForQt5.callPackage ../applications/misc/rescuetime { };
 
