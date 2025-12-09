From: "c6rg0" <gdrozbik08@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fixed the formatting with nix-shell --run treefmt
Date: Tue, 09 Dec 2025 12:20:40 +0000
Message-ID: <469272.patch.a20c9caffa9b@nixpkgs.nixlore.dev>
In-Reply-To: <469272@nixpkgs.nixlore.dev>
References: <469272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469272/commits/a20c9caffa9b099bb8175b8d803c7387e2cdb031
X-GitHub-Login: c6rg0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/cudatext/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/editors/cudatext/default.nix b/pkgs/applications/editors/cudatext/default.nix
index cab746804bfd..23d5edac8d19 100644
--- a/pkgs/applications/editors/cudatext/default.nix
+++ b/pkgs/applications/editors/cudatext/default.nix
@@ -126,7 +126,6 @@ stdenv.mkDerivation rec {
     fi
   '') additionalLexers;
 
-
   passthru.updateScript = ./update.sh;
 
   meta = with lib; {
