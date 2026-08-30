From: "Philippe Loctaux" <p@philippeloctaux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zulip: defined darwin as a bad platform
Date: Sun, 30 Aug 2026 18:05:21 +0000
Message-ID: <558123.patch.b9e3c5f902ab@nixpkgs.nixlore.dev>
In-Reply-To: <558123@nixpkgs.nixlore.dev>
References: <558123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558123/commits/b9e3c5f902ab6e1058ee0b906121aee843fc98ba
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin users can use zulip-macos instead
---
 pkgs/by-name/zu/zulip/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/zu/zulip/package.nix b/pkgs/by-name/zu/zulip/package.nix
index 9d1fca11cf12..3b342dfd5f20 100644
--- a/pkgs/by-name/zu/zulip/package.nix
+++ b/pkgs/by-name/zu/zulip/package.nix
@@ -94,6 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ andersk ];
     platforms = lib.platforms.linux;
+    badPlatforms = lib.platforms.darwin;
     mainProgram = "zulip";
   };
 })
