From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313: 3.13.16 -> 3.13.17
Date: Fri, 23 Oct 2026 07:57:49 +0000
Message-ID: <577702.patch.0488eb972e42@nixpkgs.nixlore.dev>
In-Reply-To: <577702@nixpkgs.nixlore.dev>
References: <577702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577702/commits/0488eb972e42824459f47efe94331db2ef6bdf55
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks trivial, single change, for security:
https://docs.python.org/release/3.13.17/whatsnew/changelog.html
Tested building python313 on staging-next-26.05
(x86_64-linux; there it rebuilds stdenvs)
---
 pkgs/development/interpreters/python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 25c27319dc4c..96296c58a8b1 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -59,10 +59,10 @@
       sourceVersion = {
         major = "3";
         minor = "13";
-        patch = "16";
+        patch = "17";
         suffix = "";
       };
-      hash = "sha256-9LG/s8ebW7EbjSKKElBBY7TA2rTWeYKNj18mtstqs10==";
+      hash = "sha256-YCC9EK/zv0ghvhbwiOuxWRvre4EdzY+rHaj3wip7J+c=";
       inherit passthruFun;
     };
 
