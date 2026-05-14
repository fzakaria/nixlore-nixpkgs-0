From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] extra-cmake-modules: mark as dropped
Date: Thu, 14 May 2026 13:10:23 +0000
Message-ID: <520098.patch.4845d8d807b8@nixpkgs.nixlore.dev>
In-Reply-To: <520098@nixpkgs.nixlore.dev>
References: <520098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520098/commits/4845d8d807b8e7a9e3db80b2b0b09fd760c3dadf
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was forgotten in https://github.com/NixOS/nixpkgs/pull/513691

See https://github.com/NixOS/nixpkgs/pull/513691#discussion_r3236895524

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/top-level/aliases.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 27104f80f7c3..ff2ae4181d06 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -56,6 +56,7 @@ let
     "communicator"
     "dolphin-plugins"
     "eventviews"
+    "extra-cmake-modules"
     "flatpak-kcm"
     "ghostwriter"
     "grantleetheme"
