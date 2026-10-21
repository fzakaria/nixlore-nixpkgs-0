From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toofan: 2.2.0 -> 2.4.2
Date: Wed, 21 Oct 2026 19:04:05 +0000
Message-ID: <576955.patch.326f04a45316@nixpkgs.nixlore.dev>
In-Reply-To: <576955@nixpkgs.nixlore.dev>
References: <576955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576955/commits/326f04a45316484365efc44a2583a80fa5163271
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toofan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/toofan/package.nix b/pkgs/by-name/to/toofan/package.nix
index 880b727831a9..03e74389f395 100644
--- a/pkgs/by-name/to/toofan/package.nix
+++ b/pkgs/by-name/to/toofan/package.nix
@@ -6,14 +6,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "toofan";
-  version = "2.2.0";
+  version = "2.4.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "vyrx-dev";
     repo = "toofan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pm3q6Fb/lUl49PsxQd7+0R9iFNQbDH05fn7O4pYAWi0=";
+    hash = "sha256-koYZKGDYI+8JN5fEvBWYbHefGm/oxv61Rw04M/XxoaY=";
   };
 
   vendorHash = "sha256-YSjJ8NOL97hXZLnfGYIjoKmARv+gWOsv+5qkl9konnA=";
