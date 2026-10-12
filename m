From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rspamd: 4.2.1 -> 4.2.2
Date: Mon, 12 Oct 2026 22:14:11 +0000
Message-ID: <573406.patch.f75143c7ba22@nixpkgs.nixlore.dev>
In-Reply-To: <573406@nixpkgs.nixlore.dev>
References: <573406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573406/commits/f75143c7ba22fb1909ce4b4b5bc1ab1cd7c55e17
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rspamd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rs/rspamd/package.nix b/pkgs/by-name/rs/rspamd/package.nix
index 72daa47029e2..3f746a9b7c7a 100644
--- a/pkgs/by-name/rs/rspamd/package.nix
+++ b/pkgs/by-name/rs/rspamd/package.nix
@@ -47,13 +47,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rspamd";
-  version = "4.2.1";
+  version = "4.2.2";
 
   src = fetchFromGitHub {
     owner = "rspamd";
     repo = "rspamd";
     tag = finalAttrs.version;
-    hash = "sha256-ggPK7F2nnWignJvyTMaFVppUbrVVrKorux0yQAD4usQ=";
+    hash = "sha256-fZMG9lhbQbkYU0er+EFe9DfM3xvzN+sM7PiUfFjIBpk=";
   };
 
   nativeBuildInputs = [
