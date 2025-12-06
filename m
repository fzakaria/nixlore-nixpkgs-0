From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python313: 3.13.10 -> 3.13.11
Date: Sat, 06 Dec 2025 13:20:22 +0000
Message-ID: <468416.patch.88f82adb5b06@nixpkgs.nixlore.dev>
In-Reply-To: <468416@nixpkgs.nixlore.dev>
References: <468416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468416/commits/88f82adb5b06d9e6fc3d5d77bfb196b2beb30b91
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.python.org/release/3.13.11/whatsnew/changelog.html
(cherry picked from commit c83a2227bb4c0f768595eaf43b08b848457fe2d0)
---
 pkgs/development/interpreters/python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index d8fdc04a097f..e46ce4212f89 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -20,10 +20,10 @@
         sourceVersion = {
           major = "3";
           minor = "13";
-          patch = "10";
+          patch = "11";
           suffix = "";
         };
-        hash = "sha256-vGc8BDdaGj8ICMJ7qPBBGrgRrTkKh0AxjMucYPrY/Xc=";
+        hash = "sha256-Fu3nu3zb+oldEbBkL6DlI/KR5khxlNU89tOzOMOhfqI=";
       };
     };
 
