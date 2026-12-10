From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] shairport-sync-airplay2: 5.6.3 -> 5.8.1
Date: Thu, 10 Dec 2026 17:36:29 +0000
Message-ID: <600436.patch.9a2b1e8ddd8a@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/9a2b1e8ddd8a5e34f22b3af48819178b790c69e2
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shairport-sync/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shairport-sync/package.nix b/pkgs/by-name/sh/shairport-sync/package.nix
index 57a7f4a29ede..4bf9b35e326c 100644
--- a/pkgs/by-name/sh/shairport-sync/package.nix
+++ b/pkgs/by-name/sh/shairport-sync/package.nix
@@ -57,13 +57,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shairport-sync";
-  version = "5.6.3";
+  version = "5.8.1";
 
   src = fetchFromGitHub {
     repo = "shairport-sync";
     owner = "mikebrady";
     tag = finalAttrs.version;
-    hash = "sha256-HcBRsByJ1efl84AkVu3QIYYH8OF1dLYBZsJz2NSoPT4=";
+    hash = "sha256-7RtViY+WAGxI3esCP7fzQC3a5JR61e9+yV7yGXyCkiI=";
   };
 
   nativeBuildInputs = [
