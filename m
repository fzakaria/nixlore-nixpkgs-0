From: "Letgamer" <alexstephan005@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] username-anarchy: 0.5 -> 0.6
Date: Thu, 06 Nov 2025 14:01:33 +0000
Message-ID: <459153.patch.1144ef4e0bbe@nixpkgs.nixlore.dev>
In-Reply-To: <459153@nixpkgs.nixlore.dev>
References: <459153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459153/commits/1144ef4e0bbefa92f2917aec43d2e5e2d462a9fe
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/username-anarchy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/us/username-anarchy/package.nix b/pkgs/by-name/us/username-anarchy/package.nix
index e134114ecfbe..1ce5ab023df4 100644
--- a/pkgs/by-name/us/username-anarchy/package.nix
+++ b/pkgs/by-name/us/username-anarchy/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation {
   pname = "username-anarchy";
-  version = "0.5";
+  version = "0.6";
 
   src = fetchFromGitHub {
-    rev = "d5e653f0ab31d8d3fff79b2986f6ef9624d80fba";
     owner = "urbanadventurer";
     repo = "username-anarchy";
-    hash = "sha256-1he1FzNc6y7jm/UwedG81z5QGehh2qsd1QkAsIXwrag=";
+    tag = "v0.6";
+    hash = "sha256-46hl1ynA/nc2R70VHhOqbux6B2hwiJWs/sf0ZRwNFf0=";
   };
 
   buildInputs = [ ruby ];
