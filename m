From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xkbvalidate: set pname and version
Date: Sat, 31 Jan 2026 23:36:35 +0000
Message-ID: <485770.patch.c7aef566780b@nixpkgs.nixlore.dev>
In-Reply-To: <485770@nixpkgs.nixlore.dev>
References: <485770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485770/commits/c7aef566780badeffaac524afcc1069adcb1f497
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xk/xkbvalidate/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/xk/xkbvalidate/package.nix b/pkgs/by-name/xk/xkbvalidate/package.nix
index b12390c1baa2..d22a16f1a226 100644
--- a/pkgs/by-name/xk/xkbvalidate/package.nix
+++ b/pkgs/by-name/xk/xkbvalidate/package.nix
@@ -6,6 +6,9 @@
 
 runCommandCC "xkbvalidate"
   {
+    pname = "xkbvalidate";
+    inherit (lib.trivial) version;
+
     buildInputs = [ libxkbcommon ];
     meta = {
       description = "NixOS tool to validate X keyboard configuration";
