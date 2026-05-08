From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastembed: 0.8.0 -> 0.8.0-gpu
Date: Fri, 08 May 2026 14:14:22 +0000
Message-ID: <518071.patch.0a40c5225810@nixpkgs.nixlore.dev>
In-Reply-To: <518071@nixpkgs.nixlore.dev>
References: <518071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518071/commits/0a40c52258101482e07ca682a4820f7ad0e72aeb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastembed/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastembed/default.nix b/pkgs/development/python-modules/fastembed/default.nix
index ca6900ed6f65..913dbc4fe1f8 100644
--- a/pkgs/development/python-modules/fastembed/default.nix
+++ b/pkgs/development/python-modules/fastembed/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "fastembed";
-  version = "0.8.0";
+  version = "0.8.0-gpu";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "qdrant";
     repo = "fastembed";
     tag = "v${version}";
-    hash = "sha256-oHuu2hlEdmMjA6MDU4YQ5slu6NoYwQpsJI7mvFBSBhE=";
+    hash = "sha256-V7PsOUNvDy3sunwT33MrT6FrsxsaGT6N2wG89nznbII=";
   };
 
   build-system = [ poetry-core ];
