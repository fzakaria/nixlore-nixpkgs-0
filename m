From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] postgresql_17: 17.11 -> 17.12
Date: Tue, 10 Nov 2026 08:41:57 +0000
Message-ID: <586000.patch.a9e16966117a@nixpkgs.nixlore.dev>
In-Reply-To: <586000@nixpkgs.nixlore.dev>
References: <586000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586000/commits/a9e16966117a40a911a01e898914b11c172b593a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/17.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/17.nix b/pkgs/servers/sql/postgresql/17.nix
index c374ca8e5592..fb395eb45894 100644
--- a/pkgs/servers/sql/postgresql/17.nix
+++ b/pkgs/servers/sql/postgresql/17.nix
@@ -1,7 +1,7 @@
 {
-  version = "17.11";
-  rev = "refs/tags/REL_17_11";
-  hash = "sha256-pkVBg4Rxku3rEnNhPvVoAoab55vqrDqZfW1z+umealE=";
+  version = "17.12";
+  rev = "702b3dc86d35bcc08c8e23cffa3c4d9fe9d32c85";
+  hash = "sha256-+DD+nYTFHwyDW3CIMoeTnCfyxQBXl9gvHlUmo4eOFjo=";
   muslPatches = {
     dont-use-locale-a = {
       url = "https://git.alpinelinux.org/aports/plain/main/postgresql17/dont-use-locale-a-on-musl.patch?id=d69ead2c87230118ae7f72cef7d761e761e1f37e";
