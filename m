From: "Taeer Bar-Yam" <taeer@bar-yam.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] pkgs/nominatim: add pyosmium to dependencies
Date: Tue, 30 Jun 2026 07:52:29 +0000
Message-ID: <536923.patch.59edcb3badda@nixpkgs.nixlore.dev>
In-Reply-To: <536923@nixpkgs.nixlore.dev>
References: <536923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536923/commits/59edcb3baddac8bf870095f74bc5f08ade75d219
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this gets loaded at runtime when running some commands
---
 pkgs/by-name/no/nominatim/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/no/nominatim/package.nix b/pkgs/by-name/no/nominatim/package.nix
index f5b8f182c175..b199fd1da6b4 100644
--- a/pkgs/by-name/no/nominatim/package.nix
+++ b/pkgs/by-name/no/nominatim/package.nix
@@ -58,6 +58,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     python-dotenv
     pyyaml
     mwparserfromhell
+    osmium
   ];
 
   propagatedBuildInputs = [
