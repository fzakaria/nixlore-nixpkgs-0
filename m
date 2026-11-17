From: "Isa" <hi@f2k1.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb: 7.0.45 -> 7.0.48
Date: Tue, 17 Nov 2026 16:24:40 +0000
Message-ID: <589575.patch.790c05f18541@nixpkgs.nixlore.dev>
In-Reply-To: <589575@nixpkgs.nixlore.dev>
References: <589575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589575/commits/790c05f18541d11a9fb8c146d140c05dff304051
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit afb69c1d831b3a29ed17b1aa5a5976548b34faa3)
---
 pkgs/servers/nosql/mongodb/7.0.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nosql/mongodb/7.0.nix b/pkgs/servers/nosql/mongodb/7.0.nix
index 5099223e228b..62c534b52e4f 100644
--- a/pkgs/servers/nosql/mongodb/7.0.nix
+++ b/pkgs/servers/nosql/mongodb/7.0.nix
@@ -21,8 +21,8 @@ let
 in
 buildMongoDB {
   inherit avxSupport;
-  version = "7.0.45";
-  hash = "sha256-0gpJc+PSfb+hh8/rDetfP1KFqOQHmCF27LRmdmjSOp0=";
+  version = "7.0.48";
+  hash = "sha256-2+MDQxXBR+yj89TCH9vX8WXpIWzHye9QhLGsdVXdUbo=";
   patches = [
     # ModuleNotFoundError: No module named 'mongo_tooling_metrics':
     # NameError: name 'SConsToolingMetrics' is not defined:
