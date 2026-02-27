From: "Aaron Bieber" <aaron@bolddaemon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tidal-hifi: remove myself as maintainer
Date: Fri, 27 Feb 2026 14:42:09 +0000
Message-ID: <494834.patch.dd3efddee6ac@nixpkgs.nixlore.dev>
In-Reply-To: <494834@nixpkgs.nixlore.dev>
References: <494834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494834/commits/dd3efddee6ac8b104779cb0d2f815d724a6c717e
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tidal-hifi/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ti/tidal-hifi/package.nix b/pkgs/by-name/ti/tidal-hifi/package.nix
index 92c6c5f395a3..23236cb515dd 100644
--- a/pkgs/by-name/ti/tidal-hifi/package.nix
+++ b/pkgs/by-name/ti/tidal-hifi/package.nix
@@ -219,7 +219,6 @@ buildNpmPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       gerg-l
-      qbit
       spikespaz
     ];
     # `castlabs-electron` doesn't have a distribution for `aarch64-linux`.
