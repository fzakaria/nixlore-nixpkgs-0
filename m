From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tshock: 6.1.0 -> 6.2.1
Date: Tue, 29 Sep 2026 22:15:43 +0000
Message-ID: <568401.patch.2a400f1dc619@nixpkgs.nixlore.dev>
In-Reply-To: <568401@nixpkgs.nixlore.dev>
References: <568401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568401/commits/2a400f1dc6194bbb5a00629dbc96e72ba1a27ede
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tshock/deps.json   | 4 ++--
 pkgs/by-name/ts/tshock/package.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ts/tshock/deps.json b/pkgs/by-name/ts/tshock/deps.json
index 78ccfe809b3f..b8df58d62cb3 100644
--- a/pkgs/by-name/ts/tshock/deps.json
+++ b/pkgs/by-name/ts/tshock/deps.json
@@ -196,8 +196,8 @@
   },
   {
     "pname": "OTAPI.Upcoming",
-    "version": "3.3.11",
-    "hash": "sha256-2v5hl1UUSUmGWnZXWKx2Y3ZmLUwbI0PlEb6mlb9qO0U="
+    "version": "3.3.14",
+    "hash": "sha256-bU3m2QQBjY5DO887cpWNCT0Z8xTFavRbW24Am5zcJv8="
   },
   {
     "pname": "runtime.any.System.Collections",
diff --git a/pkgs/by-name/ts/tshock/package.nix b/pkgs/by-name/ts/tshock/package.nix
index 8a3829ea13ed..55a27c37390d 100644
--- a/pkgs/by-name/ts/tshock/package.nix
+++ b/pkgs/by-name/ts/tshock/package.nix
@@ -8,13 +8,13 @@
 }:
 buildDotnetModule rec {
   pname = "tshock";
-  version = "6.1.0";
+  version = "6.2.1";
 
   src = fetchFromGitHub {
     owner = "Pryaxis";
     repo = "TShock";
     rev = "v${version}";
-    hash = "sha256-s6v/OUZmU0/kOH83N7xnurXdAtf49q/X69XWcKrKi/c=";
+    hash = "sha256-yLYcpEaDzF7hzjIbjh//G1FO1mpBtAodf3yL5ILHCsI=";
     fetchSubmodules = true;
   };
 
