From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shairport-sync-airplay2: 5.6.3 -> 5.8.1
Date: Wed, 09 Dec 2026 18:54:47 +0000
Message-ID: <599974.patch.d2a257ce41f9@nixpkgs.nixlore.dev>
In-Reply-To: <599974@nixpkgs.nixlore.dev>
References: <599974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599974/commits/d2a257ce41f96cf0f9f2d1fa663dbef6f6fa69a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209185447.tQzNvQY8bSAOtDlS1xAMYxjFqnNQpuLpgTsfpl7TOn4@z>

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
