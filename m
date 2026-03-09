From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-libp2p-daemon: 0.9.1 -> 0.9.2
Date: Mon, 09 Mar 2026 22:59:55 +0000
Message-ID: <498384.patch.1a432b3df3ec@nixpkgs.nixlore.dev>
In-Reply-To: <498384@nixpkgs.nixlore.dev>
References: <498384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498384/commits/1a432b3df3eceb5937805f2844da4149a9e3711c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-libp2p-daemon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/go-libp2p-daemon/package.nix b/pkgs/by-name/go/go-libp2p-daemon/package.nix
index ead90f4fce65..0df894b373b7 100644
--- a/pkgs/by-name/go/go-libp2p-daemon/package.nix
+++ b/pkgs/by-name/go/go-libp2p-daemon/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-libp2p-daemon";
-  version = "0.9.1";
+  version = "0.9.2";
 
   src = fetchFromGitHub {
     owner = "libp2p";
     repo = "go-libp2p-daemon";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-N/5V03HQTr7dIvMpIVRlIhEaV2f+aDF36esWMjT96HA=";
+    hash = "sha256-nXDUXf4ox6h8T9v9brktnHHfv7SfIsDW304Iat0s86E=";
   };
 
   vendorHash = "sha256-WOk06En90ys0pe5OZwhXCJJwry77t13eWg131fnQvpw=";
