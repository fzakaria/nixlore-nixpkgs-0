From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] lua: enable structuredAttrs
Date: Thu, 20 Aug 2026 07:05:33 +0000
Message-ID: <554614.patch.d45d9dc17fb4@nixpkgs.nixlore.dev>
In-Reply-To: <554614@nixpkgs.nixlore.dev>
References: <554614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554614/commits/d45d9dc17fb47307cdb97c0d4807a7f57c3fe381
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/lua-5/interpreter.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/lua-5/interpreter.nix b/pkgs/development/interpreters/lua-5/interpreter.nix
index 8128f4416944..c7cc52a75a5e 100644
--- a/pkgs/development/interpreters/lua-5/interpreter.nix
+++ b/pkgs/development/interpreters/lua-5/interpreter.nix
@@ -219,6 +219,8 @@ stdenv.mkDerivation (
         );
       };
 
+    __structuredAttrs = true;
+
     meta = {
       homepage = "https://www.lua.org";
       description = "Powerful, fast, lightweight, embeddable scripting language";
