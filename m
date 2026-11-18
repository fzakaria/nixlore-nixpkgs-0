From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpq: enable strictDeps
Date: Wed, 18 Nov 2026 14:57:59 +0000
Message-ID: <589947.patch.c9bc8031b3f0@nixpkgs.nixlore.dev>
In-Reply-To: <589947@nixpkgs.nixlore.dev>
References: <589947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589947/commits/c9bc8031b3f0fae967d5ca7a2b8e7879e7b7dfc0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/libpq.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/libpq.nix b/pkgs/servers/sql/postgresql/libpq.nix
index b9a6e3d0dcc7..8358071e7d70 100644
--- a/pkgs/servers/sql/postgresql/libpq.nix
+++ b/pkgs/servers/sql/postgresql/libpq.nix
@@ -85,6 +85,8 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
+  strictDeps = true;
+
   # causes random build failures
   enableParallelBuilding = false;
 
