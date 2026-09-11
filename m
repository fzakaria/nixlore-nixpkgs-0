From: "Etienne Lafarge" <etienne.lafarge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] davinci-resolve-studio: fix source hash
Date: Fri, 11 Sep 2026 16:40:06 +0000
Message-ID: <562336.patch.cb77d0acc2a4@nixpkgs.nixlore.dev>
In-Reply-To: <562336@nixpkgs.nixlore.dev>
References: <562336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562336/commits/cb77d0acc2a413200eb579a187e68e998b3d5a3c
X-GitHub-Login: elafarge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like the regular variant, the studio source archive served by
Blackmagic changed without a version bump. Update the hash to
match the archive actually fetched.
---
 pkgs/by-name/da/davinci-resolve/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index 58618dddba1d..597c9de405b9 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -78,7 +78,7 @@ let
             outputHashAlgo = "sha256";
             outputHash =
               if studioVariant then
-                "sha256-D5RjUukwKMpULrDfMJOPsPWW9FxhQ/IUMh76u5JLytA="
+                "sha256-P+zu8/OuFcDcIkwV3UMq0qg9U2JEGRkKDP+VLQesZjw="
               else
                 "sha256-+3SB32EHpH9/0hM3h8CrO6f7V4ZAmxUFh3P8m6QDeO0=";
 
