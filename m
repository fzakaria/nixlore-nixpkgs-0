From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snowflake: enable structuredAttrs
Date: Sun, 29 Nov 2026 23:09:52 +0000
Message-ID: <595277.patch.d7e8334551ce@nixpkgs.nixlore.dev>
In-Reply-To: <595277@nixpkgs.nixlore.dev>
References: <595277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595277/commits/d7e8334551ce7b3eb11c7060a1e7491d96ca3c3a
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snowflake/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sn/snowflake/package.nix b/pkgs/by-name/sn/snowflake/package.nix
index bda1d1a39c64..6970e7493d4e 100644
--- a/pkgs/by-name/sn/snowflake/package.nix
+++ b/pkgs/by-name/sn/snowflake/package.nix
@@ -8,6 +8,8 @@ buildGoModule (finalAttrs: {
   pname = "snowflake";
   version = "2.15.4";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitLab {
     domain = "gitlab.torproject.org";
     group = "tpo";
