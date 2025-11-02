From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeekscript: 1.3.2-unstable-2025-09-29 -> 1.3.2
Date: Sun, 02 Nov 2025 13:21:08 +0000
Message-ID: <457796.patch.2daf6f370fcf@nixpkgs.nixlore.dev>
In-Reply-To: <457796@nixpkgs.nixlore.dev>
References: <457796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457796/commits/2daf6f370fcffc4228bab3d7e084296638a657eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zeekscript/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ze/zeekscript/package.nix b/pkgs/by-name/ze/zeekscript/package.nix
index 1570a8149ee9..ef676fb1e441 100644
--- a/pkgs/by-name/ze/zeekscript/package.nix
+++ b/pkgs/by-name/ze/zeekscript/package.nix
@@ -6,7 +6,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "zeekscript";
-  version = "1.3.2-unstable-2025-09-29";
+  version = "1.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
