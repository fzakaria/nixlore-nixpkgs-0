From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renode-unstable: 1.16.0+20250805git769469683 -> 1.16.0+20250808gitb64a2d67c
Date: Mon, 11 Aug 2025 19:16:56 +0000
Message-ID: <432903.patch.bf282de3bc0e@nixpkgs.nixlore.dev>
In-Reply-To: <432903@nixpkgs.nixlore.dev>
References: <432903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432903/commits/bf282de3bc0e01a34552ed41dcdd3b0b6bb684a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renode-unstable/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/renode-unstable/package.nix b/pkgs/by-name/re/renode-unstable/package.nix
index af344a2e1608..d62f7bb77e03 100644
--- a/pkgs/by-name/re/renode-unstable/package.nix
+++ b/pkgs/by-name/re/renode-unstable/package.nix
@@ -7,11 +7,11 @@
 renode.overrideAttrs (
   finalAttrs: _: {
     pname = "renode-unstable";
-    version = "1.16.0+20250805git769469683";
+    version = "1.16.0+20250808gitb64a2d67c";
 
     src = fetchurl {
       url = "https://builds.renode.io/renode-${finalAttrs.version}.linux-dotnet.tar.gz";
-      hash = "sha256-UZSfdJ14igoqaFCwCZmy29MfKZcxr7j8RtI/epHs2WI=";
+      hash = "sha256-jhVGUM6L1WFo2A1dQmsRRoIBHKhYGZobKZcg7PkQRMo=";
     };
 
     passthru.updateScript =
