From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] postgresql_19: 19beta4 -> 19rc1
Date: Sun, 25 Oct 2026 06:11:01 +0000
Message-ID: <578639.patch.1390f0e44d09@nixpkgs.nixlore.dev>
In-Reply-To: <578639@nixpkgs.nixlore.dev>
References: <578639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578639/commits/1390f0e44d0976f422bc82d5c64cab542d851a2c
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/servers/sql/postgresql/19.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/19.nix b/pkgs/servers/sql/postgresql/19.nix
index c02973c2f764..d75d3aad6f3a 100644
--- a/pkgs/servers/sql/postgresql/19.nix
+++ b/pkgs/servers/sql/postgresql/19.nix
@@ -1,7 +1,7 @@
 {
-  version = "19beta4";
-  rev = "refs/tags/REL_19_BETA4";
-  hash = "sha256-D9Oxe7I9JyAaByRY/z8jYlIlydykJF2YvUZ2ScSD9i4=";
+  version = "19rc1";
+  rev = "refs/tags/REL_19_RC1";
+  hash = "sha256-MAe7E++6Wt9N9XDJ+4ALqJ7lJLQXbDvS7ygd//b7q7Q=";
   muslPatches = {
     dont-use-locale-a = {
       url = "https://git.alpinelinux.org/aports/plain/main/postgresql17/dont-use-locale-a-on-musl.patch?id=d69ead2c87230118ae7f72cef7d761e761e1f37e";
