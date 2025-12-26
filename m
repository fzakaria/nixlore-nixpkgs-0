From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emmy-lua-code-style: 1.5.7 -> 1.6.0
Date: Fri, 26 Dec 2025 20:39:13 +0000
Message-ID: <474429.patch.057cf253c004@nixpkgs.nixlore.dev>
In-Reply-To: <474429@nixpkgs.nixlore.dev>
References: <474429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474429/commits/057cf253c004cb9b9e6110ae91a8569b81990c6d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emmy-lua-code-style/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/em/emmy-lua-code-style/package.nix b/pkgs/by-name/em/emmy-lua-code-style/package.nix
index 718cfca41be1..465ce8d01e37 100644
--- a/pkgs/by-name/em/emmy-lua-code-style/package.nix
+++ b/pkgs/by-name/em/emmy-lua-code-style/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (self: {
   pname = "emmy-lua-code-style";
-  version = "1.5.7";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "CppCXY";
     repo = "EmmyLuaCodeStyle";
     tag = self.version;
-    hash = "sha256-Lzh4ruyrWRTwU95iTMQozpLT5w92owHsDQM874XIuOg=";
+    hash = "sha256-FYtDO9ZL7MjC+vHzrylyYBQHTtef/GM9ipt//EcLr4w=";
   };
 
   nativeBuildInputs = [ cmake ];
