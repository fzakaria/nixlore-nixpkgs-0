From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cockatrice: 2025-04-03-Release-2.10.2 -> 2026-02-22-Release-2.10.3
Date: Sun, 22 Feb 2026 20:47:59 +0000
Message-ID: <493131.patch.70ae6407ba25@nixpkgs.nixlore.dev>
In-Reply-To: <493131@nixpkgs.nixlore.dev>
References: <493131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493131/commits/70ae6407ba25d8d6189c636e2151c4c33d056a78
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cockatrice/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cockatrice/package.nix b/pkgs/by-name/co/cockatrice/package.nix
index f7dffc381bd3..30eef9c9b64b 100644
--- a/pkgs/by-name/co/cockatrice/package.nix
+++ b/pkgs/by-name/co/cockatrice/package.nix
@@ -11,13 +11,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cockatrice";
-  version = "2025-04-03-Release-2.10.2";
+  version = "2026-02-22-Release-2.10.3";
 
   src = fetchFromGitHub {
     owner = "Cockatrice";
     repo = "Cockatrice";
     rev = finalAttrs.version;
-    sha256 = "sha256-zXAK830SdGT3xN3ST8h9LLy/oWr4MH6TZf57gLfI0e8=";
+    sha256 = "sha256-GQVdn6vUW0B9vSk7ZvSDqMNhLNe86C+/gE1n6wfQIMw=";
   };
 
   nativeBuildInputs = [
