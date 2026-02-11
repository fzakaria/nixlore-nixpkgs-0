From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/26] botamusique: move env variable(s) into env for structuredAttrs
Date: Wed, 11 Feb 2026 10:06:48 +0000
Message-ID: <489376.patch.7e878a215706@nixpkgs.nixlore.dev>
In-Reply-To: <489376@nixpkgs.nixlore.dev>
References: <489376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489376/commits/7e878a21570680d73b0addfd8605ed2b94bd13d0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/botamusique/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/botamusique/package.nix b/pkgs/by-name/bo/botamusique/package.nix
index 55b85a96111d..8d86a367d3ee 100644
--- a/pkgs/by-name/bo/botamusique/package.nix
+++ b/pkgs/by-name/bo/botamusique/package.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
       --replace "version = 'git'" "version = '${version}'"
   '';
 
-  NODE_OPTIONS = "--openssl-legacy-provider";
+  env.NODE_OPTIONS = "--openssl-legacy-provider";
 
   nativeBuildInputs = [
     makeWrapper
