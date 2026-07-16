From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blockbook: 0.5.0 -> 0.6.0
Date: Thu, 16 Jul 2026 15:56:30 +0000
Message-ID: <542631.patch.3375ef807805@nixpkgs.nixlore.dev>
In-Reply-To: <542631@nixpkgs.nixlore.dev>
References: <542631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542631/commits/3375ef8078053c6367bda6065c89dc4346ba83f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blockbook/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/blockbook/package.nix b/pkgs/by-name/bl/blockbook/package.nix
index 5ecf87529d88..2a17f4a09228 100644
--- a/pkgs/by-name/bl/blockbook/package.nix
+++ b/pkgs/by-name/bl/blockbook/package.nix
@@ -18,19 +18,19 @@ let
 in
 buildGoModule rec {
   pname = "blockbook";
-  version = "0.5.0";
+  version = "0.6.0";
   commit = "657cbcf";
 
   src = fetchFromGitHub {
     owner = "trezor";
     repo = "blockbook";
     rev = "v${version}";
-    hash = "sha256-8/tyqmZE9NJWGg7zYcdei0f1lpXfehy6LM6k5VHW33g=";
+    hash = "sha256-4cam14agB782AwxUWaBlIqrGUnkD8etB4cARodCnAIw=";
   };
 
   proxyVendor = true;
 
-  vendorHash = "sha256-W29AvzfleCYC2pgHj2OB00PWBTcD2UUDbDH/z5A3bQ4=";
+  vendorHash = "sha256-Vz9voiRi2J2nlWfzt3eNkFp5M11CirHbp9YBxsPGnhk=";
 
   nativeBuildInputs = [ pkg-config ];
 
