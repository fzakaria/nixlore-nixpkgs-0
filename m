From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python315: 3.15.0b4 -> 3.15.0b5
Date: Sat, 18 Jul 2026 14:34:30 +0000
Message-ID: <543249.patch.597ad40f1206@nixpkgs.nixlore.dev>
In-Reply-To: <543249@nixpkgs.nixlore.dev>
References: <543249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543249/commits/597ad40f1206472be8823406acdf51bf24cb2899
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.python.org/3.15/whatsnew/changelog.html#python-3-15-0-beta-4
(cherry picked from commit ba6feaa09b248e7aa06ccbedcd2edc6a6031ae51)
---
 pkgs/development/interpreters/python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index c8d9b5940083..bae114da3bd1 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -92,9 +92,9 @@
         major = "3";
         minor = "15";
         patch = "0";
-        suffix = "b3";
+        suffix = "b4";
       };
-      hash = "sha256-apNa4jSmfmVJiUNzsM/rg2EYLQOyFEIyiulZirdCISc=";
+      hash = "sha256-k++5yI17ZjM2jn97j4226YmI9/dhwJt3hJRHJihBzjo=";
       inherit passthruFun;
     };
 
