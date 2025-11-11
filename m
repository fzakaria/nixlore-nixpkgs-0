From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pssh: 2.3.5 -> 2.3.6
Date: Tue, 11 Nov 2025 16:39:38 +0000
Message-ID: <460703.patch.b4491b7ff5b4@nixpkgs.nixlore.dev>
In-Reply-To: <460703@nixpkgs.nixlore.dev>
References: <460703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460703/commits/b4491b7ff5b45117bfda6156f8ed80382190c185
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/pssh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ps/pssh/package.nix b/pkgs/by-name/ps/pssh/package.nix
index 926f122b9e44..bfda57dba17a 100644
--- a/pkgs/by-name/ps/pssh/package.nix
+++ b/pkgs/by-name/ps/pssh/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pssh";
-  version = "2.3.5";
+  version = "2.3.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lilydjwg";
     repo = "pssh";
     tag = "v${version}";
-    hash = "sha256-JZOO5xmW34lvWzGL4tC9fquZOOYhub0/aa/iQ63rjHE=";
+    hash = "sha256-KG/7sHJn++eQ/tRT5pMeWDYxkf/Rk5q1x73fQoBdyx4=";
   };
 
   build-system = with python3Packages; [ setuptools ];
