From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luabridge: 2.8 -> 2.10
Date: Wed, 05 Nov 2025 00:45:00 +0000
Message-ID: <458662.patch.b907516a262a@nixpkgs.nixlore.dev>
In-Reply-To: <458662@nixpkgs.nixlore.dev>
References: <458662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458662/commits/b907516a262aabdf6db51cbe3a16073d58ec2c8f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luabridge/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/luabridge/package.nix b/pkgs/by-name/lu/luabridge/package.nix
index 2294b2aaec9b..87c9e619c4a3 100644
--- a/pkgs/by-name/lu/luabridge/package.nix
+++ b/pkgs/by-name/lu/luabridge/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "luabridge";
-  version = "2.8";
+  version = "2.10";
 
   src = fetchFromGitHub {
     owner = "vinniefalco";
     repo = "LuaBridge";
     rev = version;
-    sha256 = "sha256-gXrBNzE41SH98Xz480+uHQlxHjMHzs23AImxil5LZ0g=";
+    sha256 = "sha256-pHJU9FxG1/vAakaXxJeXFDdDbOvmgL9/88jM6CWXzjg=";
   };
 
   dontConfigure = true;
