From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etebase-server: use django 5
Date: Tue, 20 Jan 2026 21:42:36 +0000
Message-ID: <482084.patch.d09b2ec535ac@nixpkgs.nixlore.dev>
In-Reply-To: <482084@nixpkgs.nixlore.dev>
References: <482084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482084/commits/d09b2ec535ac7eb25c4ac45d754a1fc8441e22d3
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etebase-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/et/etebase-server/package.nix b/pkgs/by-name/et/etebase-server/package.nix
index f374336d0ec6..47ac932143b9 100644
--- a/pkgs/by-name/et/etebase-server/package.nix
+++ b/pkgs/by-name/et/etebase-server/package.nix
@@ -28,7 +28,7 @@ python3.pkgs.buildPythonApplication rec {
     with python3.pkgs;
     [
       aiofiles
-      django_4
+      django
       fastapi
       msgpack
       pynacl
