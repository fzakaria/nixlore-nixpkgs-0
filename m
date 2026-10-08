From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/48] termsonic: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:39 +0000
Message-ID: <571819.patch.b1d27e1d7f5b@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/b1d27e1d7f5b0cbe7dac559c0f02470b36a793a5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termsonic/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/te/termsonic/package.nix b/pkgs/by-name/te/termsonic/package.nix
index 6f402ed9a573..6705c84302de 100644
--- a/pkgs/by-name/te/termsonic/package.nix
+++ b/pkgs/by-name/te/termsonic/package.nix
@@ -20,8 +20,6 @@ buildGoModule {
 
   buildInputs = [ alsa-lib ];
 
-  strictDeps = true;
-
   meta = {
     homepage = "https://git.sixfoisneuf.fr/termsonic";
     description = "Subsonic client running in your terminal";
