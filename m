From: =?utf-8?q?Marvin_K=C3=B6nig?= <dev@mkqavi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vesktop: add "x-scheme-handler/discord" mime type
Date: Sun, 29 Mar 2026 11:52:19 +0000
Message-ID: <504668.patch.8590bd26baae@nixpkgs.nixlore.dev>
In-Reply-To: <504668@nixpkgs.nixlore.dev>
References: <504668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504668/commits/8590bd26baaeeea8fcf000af456f1921e38cc843
X-GitHub-Login: mkqavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been added in [Vencord/Vesktop#813][0].

[0]: https://github.com/Vencord/Vesktop/pull/813/changes
---
 pkgs/by-name/ve/vesktop/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index bed9156bf587..7edfe99c38d0 100644
--- a/pkgs/by-name/ve/vesktop/package.nix
+++ b/pkgs/by-name/ve/vesktop/package.nix
@@ -178,6 +178,9 @@ stdenv.mkDerivation (finalAttrs: {
       "InstantMessaging"
       "Chat"
     ];
+    mimeTypes = [
+      "x-scheme-handler/discord"
+    ];
   });
 
   passthru = {
