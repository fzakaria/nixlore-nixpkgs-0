From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libretro-shaders-slang: 0-unstable-2026-11-04 -> 0-unstable-2026-11-29
Date: Mon, 30 Nov 2026 04:33:01 +0000
Message-ID: <595375.patch.d1cc835abe6b@nixpkgs.nixlore.dev>
In-Reply-To: <595375@nixpkgs.nixlore.dev>
References: <595375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595375/commits/d1cc835abe6bf02aba00cdc71aea6a3f0c3636ff
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/li/libretro-shaders-slang/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretro-shaders-slang/package.nix b/pkgs/by-name/li/libretro-shaders-slang/package.nix
index 2557b326b89d..6cdc37f62db3 100644
--- a/pkgs/by-name/li/libretro-shaders-slang/package.nix
+++ b/pkgs/by-name/li/libretro-shaders-slang/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "libretro-shaders-slang";
-  version = "0-unstable-2026-11-04";
+  version = "0-unstable-2026-11-29";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "slang-shaders";
-    rev = "3685eda59ffd2ebe1b12cc4640581dc23552ce88";
-    hash = "sha256-C3JIp+6Xsj6cY66W437m2oEodU9uLl9N9QQFuM3TyY8=";
+    rev = "5abc83746610d90cced73d6fbe66538a2335fee1";
+    hash = "sha256-CSUHHqG8FcvBtTepR+o+TEwYwptHWscnfWeup9JMIwg=";
   };
 
   dontConfigure = true;
