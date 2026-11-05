From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mozillavpn: 2.40.0 -> 2.40.1
Date: Thu, 05 Nov 2026 17:24:30 +0000
Message-ID: <583694.patch.58ba699f231f@nixpkgs.nixlore.dev>
In-Reply-To: <583694@nixpkgs.nixlore.dev>
References: <583694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583694/commits/58ba699f231fa495ace73f978717511ea0a17a70
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mozillavpn/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mozillavpn/package.nix b/pkgs/by-name/mo/mozillavpn/package.nix
index 7baa673fa983..4c7f82cd29c0 100644
--- a/pkgs/by-name/mo/mozillavpn/package.nix
+++ b/pkgs/by-name/mo/mozillavpn/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mozillavpn";
-  version = "2.40.0";
+  version = "2.40.1";
   src = fetchFromGitHub {
     owner = "mozilla-mobile";
     repo = "mozilla-vpn-client";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-UjqcunkOS9pTBCRk2R9zzzNwbHZMGfHuzzhwBZYy5c4=";
+    hash = "sha256-3L892Q4BIicahoAAqyqZD0Y42fwmGrzUjlPlTgKwdQc=";
   };
   patches = [
   ];
