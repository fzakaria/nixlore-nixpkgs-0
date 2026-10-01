From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] python313: 3.13.15 -> 3.13.16
Date: Thu, 01 Oct 2026 19:14:48 +0000
Message-ID: <569137.patch.54fb96b79113@nixpkgs.nixlore.dev>
In-Reply-To: <569137@nixpkgs.nixlore.dev>
References: <569137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569137/commits/54fb96b79113760014a6a0387c27786279e69026
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.python.org/release/3.13.16/whatsnew/changelog.html

Fixes: CVE-2026-82049, CVE-2026-19445, CVE-2026-15806

(cherry picked from commit f742cf461e419e5c0dc3e9792f805c6b13600734)
---
 pkgs/development/interpreters/python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index d383a8b3957d..51dc5ed14f15 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -20,10 +20,10 @@
         sourceVersion = {
           major = "3";
           minor = "13";
-          patch = "15";
+          patch = "16";
           suffix = "";
         };
-        hash = "sha256-HmanlFpIOQ7kwqQmig5BhYhAWaE8SqttFIqiCN7qSnY=";
+        hash = "sha256-9LG/s8ebW7EbjSKKElBBY7TA2rTWeYKNj18mtstqs10==";
       };
     };
 
