From: "Alex Gavin" <a_gavin@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hostapd: enable cli line editing and history
Date: Mon, 01 Dec 2025 04:06:56 +0000
Message-ID: <466729.patch.fbf51869558d@nixpkgs.nixlore.dev>
In-Reply-To: <466729@nixpkgs.nixlore.dev>
References: <466729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466729/commits/fbf51869558d9636fd064c2c51433022a1e2056b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling this config option permits command
tab completion.

(cherry picked from commit 82930a23b107973a585115b466e2d94cc5fbc94d)
---
 pkgs/by-name/ho/hostapd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ho/hostapd/package.nix b/pkgs/by-name/ho/hostapd/package.nix
index 337d4c95c150..044b8522bf7d 100644
--- a/pkgs/by-name/ho/hostapd/package.nix
+++ b/pkgs/by-name/ho/hostapd/package.nix
@@ -90,6 +90,7 @@ stdenv.mkDerivation rec {
     CONFIG_ACS=y
     CONFIG_WNM=y
     CONFIG_MBO=y
+    CONFIG_WPA_CLI_EDIT=y
 
     CONFIG_IEEE80211R=y
     CONFIG_IEEE80211W=y
