From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mastodon: 4.3.15 -> 4.3.16
Date: Mon, 08 Dec 2025 21:34:23 +0000
Message-ID: <469105.patch.a2bf3d11bb58@nixpkgs.nixlore.dev>
In-Reply-To: <469105@nixpkgs.nixlore.dev>
References: <469105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469105/commits/a2bf3d11bb588dae54c88a793d49eb37ed11fb1a
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mastodon/mastodon/releases/tag/v4.3.16
---
 pkgs/servers/mastodon/source.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/mastodon/source.nix b/pkgs/servers/mastodon/source.nix
index b903c53d2c4e..61ec3585fb92 100644
--- a/pkgs/servers/mastodon/source.nix
+++ b/pkgs/servers/mastodon/source.nix
@@ -5,14 +5,14 @@
   patches ? [ ],
 }:
 let
-  version = "4.3.15";
+  version = "4.3.16";
 in
 applyPatches {
   src = fetchFromGitHub {
     owner = "mastodon";
     repo = "mastodon";
     rev = "v${version}";
-    hash = "sha256-H8zHWzPmHWnXRB8BbYQc9eU9qfM9RlpkBMolkWhWtrg=";
+    hash = "sha256-14dz359M2lrCeRwVfGhcifhvXKzT2zJB+zAe2gqV7cI=";
 
     passthru = {
       inherit version;
