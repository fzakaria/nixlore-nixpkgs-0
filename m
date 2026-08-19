From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] poetryPlugins.poetry-plugin-migrate: 0.1.1 -> 0.2.1
Date: Wed, 19 Aug 2026 10:13:18 +0000
Message-ID: <554240.patch.25309c5721f1@nixpkgs.nixlore.dev>
In-Reply-To: <554240@nixpkgs.nixlore.dev>
References: <554240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554240/commits/25309c5721f14a9ace5b88a6eb36aaca771394ff
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poetry/plugins/poetry-plugin-migrate.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/poetry/plugins/poetry-plugin-migrate.nix b/pkgs/by-name/po/poetry/plugins/poetry-plugin-migrate.nix
index 9939eb145d4a..3db202a2239c 100644
--- a/pkgs/by-name/po/poetry/plugins/poetry-plugin-migrate.nix
+++ b/pkgs/by-name/po/poetry/plugins/poetry-plugin-migrate.nix
@@ -9,14 +9,14 @@
 }:
 buildPythonPackage rec {
   pname = "poetry-plugin-migrate";
-  version = "0.1.1";
+  version = "0.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zyf722";
     repo = "poetry-plugin-migrate";
     tag = version;
-    hash = "sha256-78H4/vHp8W7h6v6OWUdx9pX4142YiNGUFZXHoxxXw1M=";
+    hash = "sha256-ly3ydaYgQl4GEb2Iq8tefe/+0uuA9fsBdqedp971XL4=";
   };
 
   build-system = [
