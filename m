From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] botamusqiue: fix runtime deps for python313
Date: Tue, 09 Sep 2025 17:25:46 +0000
Message-ID: <441525.patch.4ad3615cc4b3@nixpkgs.nixlore.dev>
In-Reply-To: <441525@nixpkgs.nixlore.dev>
References: <441525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441525/commits/4ad3615cc4b3ce9fd811acbba4ce1f51366252db
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/botamusique/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bo/botamusique/package.nix b/pkgs/by-name/bo/botamusique/package.nix
index 7f46613e2b41..19c73bdf9527 100644
--- a/pkgs/by-name/bo/botamusique/package.nix
+++ b/pkgs/by-name/bo/botamusique/package.nix
@@ -80,6 +80,7 @@ stdenv.mkDerivation rec {
   ];
 
   pythonPath = with python3Packages; [
+    audioop-lts
     flask
     magic
     mutagen
