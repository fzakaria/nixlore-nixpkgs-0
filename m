From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rspamd: 4.2.2 -> 4.2.3
Date: Sat, 24 Oct 2026 17:02:55 +0000
Message-ID: <578389.patch.43367327fc71@nixpkgs.nixlore.dev>
In-Reply-To: <578389@nixpkgs.nixlore.dev>
References: <578389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578389/commits/43367327fc7100a7bd319a1bf4e7dffeb7626a29
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rspamd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rs/rspamd/package.nix b/pkgs/by-name/rs/rspamd/package.nix
index 3f746a9b7c7a..15c0e7110359 100644
--- a/pkgs/by-name/rs/rspamd/package.nix
+++ b/pkgs/by-name/rs/rspamd/package.nix
@@ -47,13 +47,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rspamd";
-  version = "4.2.2";
+  version = "4.2.3";
 
   src = fetchFromGitHub {
     owner = "rspamd";
     repo = "rspamd";
     tag = finalAttrs.version;
-    hash = "sha256-fZMG9lhbQbkYU0er+EFe9DfM3xvzN+sM7PiUfFjIBpk=";
+    hash = "sha256-/fS50gS2l2fFU5Uxi6aC+im8Jw2hTU8/lUaDMVAv0O4=";
   };
 
   nativeBuildInputs = [
