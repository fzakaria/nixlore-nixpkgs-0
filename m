From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zeekscript: 1.3.2-unstable-2025-11-10 -> 1.3.2-61
Date: Fri, 12 Dec 2025 23:13:24 +0000
Message-ID: <470282.patch.ca6373a95278@nixpkgs.nixlore.dev>
In-Reply-To: <470282@nixpkgs.nixlore.dev>
References: <470282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470282/commits/ca6373a952789fb3feba0590d69ec2517bb64560
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No actual changes, only the version number.

(cherry picked from commit ee3193c009e8fca78b7f5c6762bfd6004d50ae5c)
---
 pkgs/by-name/ze/zeekscript/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ze/zeekscript/package.nix b/pkgs/by-name/ze/zeekscript/package.nix
index ae784bd464ac..92f8bf43094b 100644
--- a/pkgs/by-name/ze/zeekscript/package.nix
+++ b/pkgs/by-name/ze/zeekscript/package.nix
@@ -7,7 +7,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "zeekscript";
-  version = "1.3.2-unstable-2025-11-10";
+  version = "1.3.2-61";
   pyproject = true;
 
   src = fetchFromGitHub {
