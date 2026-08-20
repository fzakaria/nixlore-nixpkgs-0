From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] osmo-bts: 1.11.0 -> 1.12.0
Date: Thu, 20 Aug 2026 20:01:29 +0000
Message-ID: <554801.patch.3ba183f26f64@nixpkgs.nixlore.dev>
In-Reply-To: <554801@nixpkgs.nixlore.dev>
References: <554801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554801/commits/3ba183f26f64b78feca0feec9e8a8c4f34cf3668
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osmo-bts/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/osmo-bts/package.nix b/pkgs/by-name/os/osmo-bts/package.nix
index 185c91626cb3..4c7160a010b9 100644
--- a/pkgs/by-name/os/osmo-bts/package.nix
+++ b/pkgs/by-name/os/osmo-bts/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "osmo-bts";
-  version = "1.11.0";
+  version = "1.12.0";
 
   src = fetchFromGitHub {
     owner = "osmocom";
     repo = "osmo-bts";
     rev = finalAttrs.version;
-    hash = "sha256-eqra1dh84c3mv4ISqrwe7dbhlawWNGvuYd1CDLAfwNk=";
+    hash = "sha256-i3MUWTsZQ0kABzLp/bMM/mEAaw3FDWMUYRwvJtCYpsU=";
   };
 
   postPatch = ''
