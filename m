From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.keba-kecontact: 4.3.0 -> 4.3.1
Date: Tue, 27 Oct 2026 02:26:57 +0000
Message-ID: <579491.patch.a227a3a2380c@nixpkgs.nixlore.dev>
In-Reply-To: <579491@nixpkgs.nixlore.dev>
References: <579491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579491/commits/a227a3a2380c7bdca5a75689b6cbe584f8c3ef31
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/keba-kecontact/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/keba-kecontact/default.nix b/pkgs/development/python-modules/keba-kecontact/default.nix
index d6ffd64a2194..48734c2fb57a 100644
--- a/pkgs/development/python-modules/keba-kecontact/default.nix
+++ b/pkgs/development/python-modules/keba-kecontact/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "keba-kecontact";
-  version = "4.3.0";
+  version = "4.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dannerph";
     repo = "keba-kecontact";
     tag = version;
-    hash = "sha256-gIqHo+J/I4vqJCs/r3ZHo3kChefTRqpVmdw3r3y3Hzk=";
+    hash = "sha256-Ir/7lP8TDyOTwIMXKv2d9HYuT9onxrQskdkNhQYaOvU=";
   };
 
   build-system = [ hatchling ];
