From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] librsvg: set correct versionPolicy
Date: Thu, 03 Sep 2026 11:48:35 +0000
Message-ID: <559510.patch.7a63c6b7f13e@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/7a63c6b7f13eb38b13071f8559a344ad5479f871
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librsvg/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/librsvg/package.nix b/pkgs/by-name/li/librsvg/package.nix
index 0500a7ee115b..2de7bededdff 100644
--- a/pkgs/by-name/li/librsvg/package.nix
+++ b/pkgs/by-name/li/librsvg/package.nix
@@ -187,6 +187,7 @@ stdenv.mkDerivation (finalAttrs: {
       let
         updateSource = gnome.updateScript {
           packageName = "librsvg";
+          versionPolicy = "ninety-micro-unstable";
         };
 
         updateLockfile = {
