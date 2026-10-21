From: "Ben McKay" <bmckay959@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update PHP version from 8.5.11 to 8.5.12
Date: Wed, 21 Oct 2026 14:00:35 +0000
Message-ID: <576854.patch.a7256711b625@nixpkgs.nixlore.dev>
In-Reply-To: <576854@nixpkgs.nixlore.dev>
References: <576854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576854/commits/a7256711b625404bed054917dc16fa8732555bae
X-GitHub-Login: bmckay959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-109618 and CVE-2026-109619. The PHP security team rates each CVSS 9.2 and was an emergency release.
---
 pkgs/development/interpreters/php/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 223edd87419a..d6bb17c86efe 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -79,8 +79,8 @@ in
     hash = "sha256-QglpTXsPY8RaN3PgfNwrv8cSSSZaXZUbH/U+EUftxco=";
   };
   php85 = mkPhp {
-    version = "8.5.11";
-    hash = "sha256-3JQHFqjHPlMcAHjuy5VdWV0yHsLMnUcUnPAInqbhj2Q=";
+    version = "8.5.12";
+    hash = "sha256-/7YO3EN87WO1E35JhNs3moERxQBJxxFRDYuVgnfvwag=";
   };
   php86 = mkPhp rec {
     version = "8.6.0RC3";
