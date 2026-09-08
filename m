From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asn1tools: 0.167.0 -> 0.169.0
Date: Tue, 08 Sep 2026 16:05:52 +0000
Message-ID: <561315.patch.a0d8833594e4@nixpkgs.nixlore.dev>
In-Reply-To: <561315@nixpkgs.nixlore.dev>
References: <561315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561315/commits/a0d8833594e4e656033d8c6c61cf6a5886a41d4e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asn1tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asn1tools/default.nix b/pkgs/development/python-modules/asn1tools/default.nix
index fd3575e6bc77..f26c841feb50 100644
--- a/pkgs/development/python-modules/asn1tools/default.nix
+++ b/pkgs/development/python-modules/asn1tools/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "asn1tools";
-  version = "0.167.0";
+  version = "0.169.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "eerimoq";
     repo = "asn1tools";
     tag = version;
-    hash = "sha256-86bdBYlAVJfd3EY8s0t6ZDRA/qZVWuHD4Jxa1n1Ke5E=";
+    hash = "sha256-zzAX56MXnAJwewpH4ZufmujgH/zWUpva75JgRxEk0wQ=";
   };
 
   build-system = [ setuptools ];
