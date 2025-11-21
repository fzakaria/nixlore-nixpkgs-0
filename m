From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mastodon: 4.3.14 -> 4.3.15
Date: Fri, 21 Nov 2025 11:35:24 +0000
Message-ID: <463725.patch.5c5795bac56a@nixpkgs.nixlore.dev>
In-Reply-To: <463725@nixpkgs.nixlore.dev>
References: <463725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463725/commits/5c5795bac56a6eb633b0b99cfeae679057a54721
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mastodon/mastodon/releases/tag/v4.3.15
---
 pkgs/servers/mastodon/source.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/mastodon/source.nix b/pkgs/servers/mastodon/source.nix
index 060e790b473f..b903c53d2c4e 100644
--- a/pkgs/servers/mastodon/source.nix
+++ b/pkgs/servers/mastodon/source.nix
@@ -5,18 +5,18 @@
   patches ? [ ],
 }:
 let
-  version = "4.3.14";
+  version = "4.3.15";
 in
 applyPatches {
   src = fetchFromGitHub {
     owner = "mastodon";
     repo = "mastodon";
     rev = "v${version}";
-    hash = "sha256-6z1JHnTZbd8tJgIeIazMAc4xRi4+VnvN1sjueFdOAdw=";
+    hash = "sha256-H8zHWzPmHWnXRB8BbYQc9eU9qfM9RlpkBMolkWhWtrg=";
 
     passthru = {
       inherit version;
-      yarnHash = "sha256-IC4d/skIHEzJPuKlq4rMAqV+ydqquA6toq4WWCfuDxo=";
+      yarnHash = "sha256-kcAc5zLutwOWOjWR2F5sg9CNS3w+WHKjYvbF4Fft/4M=";
       yarnMissingHashes = null;
     };
   };
