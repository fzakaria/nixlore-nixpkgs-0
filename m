From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] whatstyle: fix postPatch
Date: Tue, 11 Nov 2025 20:10:19 +0000
Message-ID: <460756.patch.70947273a4e7@nixpkgs.nixlore.dev>
In-Reply-To: <460756@nixpkgs.nixlore.dev>
References: <460756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460756/commits/70947273a4e7982d3788b2aecb0fd4019f91b6f3
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/whatstyle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/whatstyle/default.nix b/pkgs/development/tools/misc/whatstyle/default.nix
index ca9839c2fedf..07c78d872452 100644
--- a/pkgs/development/tools/misc/whatstyle/default.nix
+++ b/pkgs/development/tools/misc/whatstyle/default.nix
@@ -18,8 +18,8 @@ python3.pkgs.buildPythonApplication rec {
 
   # Fix references to previous version, to avoid confusion:
   postPatch = ''
-    substituteInPlace setup.py --replace-fail 0.1.6 ${version}
-    substituteInPlace whatstyle.py --replace-fail 0.1.6 ${version}
+    substituteInPlace setup.py --replace-fail 0.1.9 ${version}
+    substituteInPlace whatstyle.py --replace-fail 0.1.9 ${version}
   '';
 
   nativeCheckInputs = [
