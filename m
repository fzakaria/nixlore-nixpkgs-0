From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zeekscript: 1.3.2-unstable-2025-11-10 -> 1.3.2-61
Date: Sat, 29 Nov 2025 16:09:26 +0000
Message-ID: <466301.patch.ee3193c009e8@nixpkgs.nixlore.dev>
In-Reply-To: <466301@nixpkgs.nixlore.dev>
References: <466301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466301/commits/ee3193c009e8fca78b7f5c6762bfd6004d50ae5c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No actual changes, only the version number.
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
