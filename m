From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.supabase: fix pname
Date: Wed, 27 Aug 2025 04:49:27 +0000
Message-ID: <437387.patch.9808c80cd83f@nixpkgs.nixlore.dev>
In-Reply-To: <437387@nixpkgs.nixlore.dev>
References: <437387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437387/commits/9808c80cd83fe4fe04ef38d494ade4dc94d952f3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/supabase/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/supabase/default.nix b/pkgs/development/python-modules/supabase/default.nix
index ddfb3e461ca9..2705864279f4 100644
--- a/pkgs/development/python-modules/supabase/default.nix
+++ b/pkgs/development/python-modules/supabase/default.nix
@@ -16,7 +16,7 @@
 }:
 
 buildPythonPackage rec {
-  pname = "supabase-py";
+  pname = "supabase";
   version = "2.16.0";
   pyproject = true;
 
