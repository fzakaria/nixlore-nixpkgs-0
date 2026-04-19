From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ivpn-service: set strictDeps and __structuredAttrs
Date: Sun, 19 Apr 2026 21:11:25 +0000
Message-ID: <511560.patch.c9e19b6a6642@nixpkgs.nixlore.dev>
In-Reply-To: <511560@nixpkgs.nixlore.dev>
References: <511560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511560/commits/c9e19b6a66426ac8a75a7451fd12ebbf183e5f3f
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iv/ivpn-service/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/iv/ivpn-service/package.nix b/pkgs/by-name/iv/ivpn-service/package.nix
index ea75f4e1ccb9..37c67ce44ace 100644
--- a/pkgs/by-name/iv/ivpn-service/package.nix
+++ b/pkgs/by-name/iv/ivpn-service/package.nix
@@ -29,6 +29,9 @@ buildGoModule (finalAttrs: {
     hash = "sha256-Y+oW/2WDkH/YydR+xSzEHPdCNKTmmsV4yEsju+OmDYE=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   modRoot = "daemon";
   vendorHash = "sha256-DVKSCcEeE7vI8aOYuEwk22n0wtF7MMDOyAgYoXYadwI=";
 
