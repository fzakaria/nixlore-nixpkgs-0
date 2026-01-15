From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] paperless-ngx: add patch for GHSA-28cf-xvcf-hw6m
Date: Thu, 15 Jan 2026 10:07:57 +0000
Message-ID: <480319.patch.a34a84efc4f1@nixpkgs.nixlore.dev>
In-Reply-To: <480319@nixpkgs.nixlore.dev>
References: <480319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480319/commits/a34a84efc4f18b7b90f4a5e9d8d2d7117102dc9b
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/paperless-ngx/paperless-ngx/security/advisories/GHSA-28cf-xvcf-hw6m

Not-cherry-picked-because: version on stable too old for bump
---
 pkgs/by-name/pa/paperless-ngx/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 3f604949f983..52413d025d7f 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -169,6 +169,11 @@ python.pkgs.buildPythonApplication rec {
       url = "https://github.com/paperless-ngx/paperless-ngx/commit/bf38ae98f1ac3bae2c6006888a8705e42fbb804f.patch";
       hash = "sha256-ATjtB7dmrXk/R+zjc0y2jJkmvVN7Gmqf0aWMRG9EN7I=";
     })
+    (fetchpatch {
+      name = "GHSA-28cf-xvcf-hw6m.patch";
+      url = "https://github.com/paperless-ngx/paperless-ngx/commit/7c457466b76d7a4abeca521043de69d3c1f4eb11.patch";
+      hash = "sha256-t2/3lnhj1eywGiX1zmo7aJ+aOEdTWr0xe7yaFj8NeMs=";
+    })
   ];
 
   postPatch = ''
