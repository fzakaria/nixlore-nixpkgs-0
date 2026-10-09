From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python315: 3.15.0rc2 -> 3.15.0
Date: Fri, 09 Oct 2026 21:00:36 +0000
Message-ID: <572243.patch.2f6c721c97c8@nixpkgs.nixlore.dev>
In-Reply-To: <572243@nixpkgs.nixlore.dev>
References: <572243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572243/commits/2f6c721c97c8b312be627aa5757ffad753cb082b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.python.org/release/3.15.0/whatsnew/changelog.html
(cherry picked from commit 7b33299026abe05086144fbdf4b0ef8654cbae86)
---
 pkgs/development/interpreters/python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 0bc7e13900a9..ea981fcd28e8 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -92,9 +92,9 @@
         major = "3";
         minor = "15";
         patch = "0";
-        suffix = "rc2";
+        suffix = "";
       };
-      hash = "sha256-jZOvXqqupa39Qb14anuj8D8q0atXxqZeC5Y96rkdWtc=";
+      hash = "sha256-ukvtG6NGuRaJC3bZ4yBFFCCqafZAiZfTPGZILurj1XU=";
       inherit passthruFun;
     };
 
