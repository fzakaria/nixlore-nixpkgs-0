From: "Smeagol" <thesmeagol360@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] papermc: 1.21.10-129 -> 26.2-60
Date: Sun, 12 Jul 2026 23:59:24 +0000
Message-ID: <541251.patch.260b9174ad26@nixpkgs.nixlore.dev>
In-Reply-To: <541251@nixpkgs.nixlore.dev>
References: <541251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541251/commits/260b9174ad26eb9142b4f22a42d0ab094b19b61b
X-GitHub-Login: IamSmeagol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

papermcServers.papermc: 1.21.10-129 -> 1.21.10-130
papermcServers.papermc: 1.21.11-69 -> 1.21.11-132
papermcServers.papermc: Adds 26.1.1-29
papermcServers.papermc: Adds 26.1.2-74
papermcServers.papermc: Adds 26.2-60
---
 pkgs/games/papermc/versions.json | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/papermc/versions.json b/pkgs/games/papermc/versions.json
index d184271e878a..a0c27559c12d 100644
--- a/pkgs/games/papermc/versions.json
+++ b/pkgs/games/papermc/versions.json
@@ -92,11 +92,23 @@
         "version": "1.21.9-59"
     },
     "1.21.10": {
-        "hash": "sha256-dOOibDKgncuyE67CehB0Z3OeJ7EtvoKxo+ekt9BZxzA=",
-        "version": "1.21.10-129"
+        "hash": "sha256-FYcD91om+ELqZWs9xtdb89HsF2uXosNjhNC4Czhxr1M=",
+        "version": "1.21.10-130"
     },
     "1.21.11": {
-        "hash": "sha256-zzdPKvnXHfzHU0Pze3IqerywkcV0ExuV47E8b8LLj64=",
-        "version": "1.21.11-69"
+        "hash": "sha256-X/70Ze7rXyo8I6JEGdl8Ua/X27SSP/Qt+aP1i7ocz7o=",
+        "version": "1.21.11-132"
+    },
+    "26.1.1": {
+        "hash": "sha256-Q9CO1Sx69On3J2kSJQGlwV+Zx6zgxCij7vBA/T9v28U=",
+        "version": "26.1.1-29"
+    },
+    "26.1.2": {
+        "hash": "sha256-HXCx2rnPSm3mFSCaU286RaIYYkAlPEKCE84hiKuV5fc=",
+        "version": "26.1.2-74"
+    },
+    "26.2": {
+        "hash": "sha256-wuzmxIHHC382kjTP82KMNUFN8AXFEEPMi01RqL+FOsg=",
+        "version": "26.2-60"
     }
 }
