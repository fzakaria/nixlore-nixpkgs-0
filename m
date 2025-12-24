From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jsonfmt: use tag
Date: Wed, 24 Dec 2025 19:58:29 +0000
Message-ID: <473915.patch.500547117de5@nixpkgs.nixlore.dev>
In-Reply-To: <473915@nixpkgs.nixlore.dev>
References: <473915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473915/commits/500547117de5f63120ae8ddb7237fe0a0ed43d90
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jsonfmt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/js/jsonfmt/package.nix b/pkgs/by-name/js/jsonfmt/package.nix
index d5351b4ff873..b44ada35049d 100644
--- a/pkgs/by-name/js/jsonfmt/package.nix
+++ b/pkgs/by-name/js/jsonfmt/package.nix
@@ -13,7 +13,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "caarlos0";
     repo = "jsonfmt";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-CMBqqTGpqoErFPKn4lxMB9XrdlhZcY6qbRZZVUVMQj0=";
   };
 
@@ -34,7 +34,7 @@ buildGoModule rec {
   meta = {
     description = "Formatter for JSON files";
     homepage = "https://github.com/caarlos0/jsonfmt";
-    changelog = "https://github.com/caarlos0/jsonfmt/releases/tag/${src.rev}";
+    changelog = "https://github.com/caarlos0/jsonfmt/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = [ ];
     mainProgram = "jsonfmt";
