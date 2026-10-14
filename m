From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] telegram-bot-api: 10.2 -> 10.3
Date: Wed, 14 Oct 2026 17:28:48 +0000
Message-ID: <574074.patch.0b9d5e625afe@nixpkgs.nixlore.dev>
In-Reply-To: <574074@nixpkgs.nixlore.dev>
References: <574074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574074/commits/0b9d5e625afec5606d72f03dfb0ca7fd18e00372
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 33c652850a06a30d75fc3a23fb86d2f09392566b)
---
 pkgs/by-name/te/telegram-bot-api/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/telegram-bot-api/package.nix b/pkgs/by-name/te/telegram-bot-api/package.nix
index ad3d9f6fdc20..c975fbb11217 100644
--- a/pkgs/by-name/te/telegram-bot-api/package.nix
+++ b/pkgs/by-name/te/telegram-bot-api/package.nix
@@ -11,14 +11,14 @@
 
 stdenv.mkDerivation {
   pname = "telegram-bot-api";
-  version = "10.2";
+  version = "10.3";
 
   src = fetchFromGitHub {
     owner = "tdlib";
     repo = "telegram-bot-api";
     # https://github.com/tdlib/telegram-bot-api/issues/783
-    rev = "adfd7f6a8e990272851777eeb3ae0def4216f161";
-    hash = "sha256-sICBisUDMirUOMN5ORQ2B9Wo8KC91hIn1sHyt2xClJ0=";
+    rev = "e3e9dd8e5b3d7ab8537cd5a10dc31d5ffa8f82d1";
+    hash = "sha256-I3pCoAUgB2ilDLm4jRgIq32lyvAfvsfyhcEKEx7+6iQ";
     fetchSubmodules = true;
   };
 
