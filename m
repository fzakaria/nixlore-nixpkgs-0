From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313: 3.13.14 -> 3.13.15
Date: Wed, 05 Aug 2026 23:08:37 +0000
Message-ID: <549701.patch.635910a86aad@nixpkgs.nixlore.dev>
In-Reply-To: <549701@nixpkgs.nixlore.dev>
References: <549701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549701/commits/635910a86aad268a12ed91522593c07e9e9041ae
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.python.org/release/3.13.15/whatsnew/changelog.html

(cherry picked from commit f392f19a940905d33402d498ed578ec0d6320694)
---
 pkgs/development/interpreters/python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index b94cdecfe957..a8cb1a46619c 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -20,10 +20,10 @@
         sourceVersion = {
           major = "3";
           minor = "13";
-          patch = "14";
+          patch = "15";
           suffix = "";
         };
-        hash = "sha256-Y55DJDxiCjCPloIT354A8vj2IzL3rbqnp+65eDBXxpA=";
+        hash = "sha256-HmanlFpIOQ7kwqQmig5BhYhAWaE8SqttFIqiCN7qSnY=";
       };
     };
 
