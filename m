From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] netbox: add missing tzdata dependency
Date: Mon, 24 Aug 2026 18:00:55 +0000
Message-ID: <556140.patch.0b3cdfb7af98@nixpkgs.nixlore.dev>
In-Reply-To: <556140@nixpkgs.nixlore.dev>
References: <556140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556140/commits/0b3cdfb7af982f498ad2e817bd7af0d8a9063b32
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As specified in upstream's `base_requirements.txt`
---
 pkgs/by-name/ne/netbox/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/netbox/package.nix b/pkgs/by-name/ne/netbox/package.nix
index ef87de172a6e..1f4b1019198e 100644
--- a/pkgs/by-name/ne/netbox/package.nix
+++ b/pkgs/by-name/ne/netbox/package.nix
@@ -80,6 +80,7 @@ py.pkgs.buildPythonApplication (finalAttrs: {
         strawberry-graphql-django
         svgwrite
         tablib
+        tzdata
 
         # Optional dependencies, kept here for backward compatibility
 
