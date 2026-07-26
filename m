From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql_19: 19beta1 -> 19beta2
Date: Sun, 26 Jul 2026 08:59:43 +0000
Message-ID: <545881.patch.742ae9683bbd@nixpkgs.nixlore.dev>
In-Reply-To: <545881@nixpkgs.nixlore.dev>
References: <545881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545881/commits/742ae9683bbdef4d0ff2b7d444c23a2c03b3a395
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement:
https://www.postgresql.org/about/news/postgresql-19-beta-2-released-3350/
---
 pkgs/servers/sql/postgresql/19.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/19.nix b/pkgs/servers/sql/postgresql/19.nix
index 9ee9780fbfa5..f606db9806f7 100644
--- a/pkgs/servers/sql/postgresql/19.nix
+++ b/pkgs/servers/sql/postgresql/19.nix
@@ -1,7 +1,7 @@
 {
-  version = "19beta1";
-  rev = "refs/tags/REL_19_BETA1";
-  hash = "sha256-thvbttX8wwGLf5tMJRHl86Xv8OgINzahoqB/AzAdtMI=";
+  version = "19beta2";
+  rev = "refs/tags/REL_19_BETA2";
+  hash = "sha256-3bfWDt6+iXJG/Wy2i8R7B+H7fMbLsSSD3qzuOXTpmtc=";
   muslPatches = {
     dont-use-locale-a = {
       url = "https://git.alpinelinux.org/aports/plain/main/postgresql17/dont-use-locale-a-on-musl.patch?id=d69ead2c87230118ae7f72cef7d761e761e1f37e";
