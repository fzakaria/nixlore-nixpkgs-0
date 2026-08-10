From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/36] tcl: enable structuredAttrs
Date: Mon, 10 Aug 2026 13:22:49 +0000
Message-ID: <551143.patch.bdcbad850048@nixpkgs.nixlore.dev>
In-Reply-To: <551143@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143/commits/bdcbad850048064d1e8309a4d6e4b2db0f5fe1fb
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/tcl/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
index 8cec1272e35c..a23d918596d0 100644
--- a/pkgs/development/interpreters/tcl/generic.nix
+++ b/pkgs/development/interpreters/tcl/generic.nix
@@ -129,6 +129,8 @@ let
         ''}
       '';
 
+    __structuredAttrs = true;
+
     meta = {
       description = "Tcl scripting language";
       homepage = "https://www.tcl.tk/";
