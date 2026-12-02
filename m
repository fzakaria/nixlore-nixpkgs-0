From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alibabacloud-cs20151215: 7.4.1 -> 7.4.2
Date: Wed, 02 Dec 2026 08:35:18 +0000
Message-ID: <596486.patch.65570d9296f8@nixpkgs.nixlore.dev>
In-Reply-To: <596486@nixpkgs.nixlore.dev>
References: <596486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596486/commits/65570d9296f89d05287ee3adad27434695e55398
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-cs20151215/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix b/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix
index 7eb03d7075d4..fe6f23989465 100644
--- a/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-cs20151215";
-  version = "7.4.1";
+  version = "7.4.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_cs20151215";
     inherit (finalAttrs) version;
-    hash = "sha256-yNwy863Z2FZFsEznoR0doIDY9wnxzRuhMx5K/inhrU8=";
+    hash = "sha256-n4qm27kKLgm5/PxImCrLDpI5lutovlzjuFNkmhSZSmY=";
   };
 
   build-system = [ setuptools ];
