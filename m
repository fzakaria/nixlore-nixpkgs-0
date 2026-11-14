From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wg-access-server: mark with knownVulnerabilities
Date: Sat, 14 Nov 2026 19:57:20 +0000
Message-ID: <588322.patch.89d5bc7e422b@nixpkgs.nixlore.dev>
In-Reply-To: <588322@nixpkgs.nixlore.dev>
References: <588322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588322/commits/89d5bc7e422bc939ce93c1cff39e853822a22dd8
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wg/wg-access-server/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/wg/wg-access-server/package.nix b/pkgs/by-name/wg/wg-access-server/package.nix
index 387e84735ec3..04ca746ae5a8 100644
--- a/pkgs/by-name/wg/wg-access-server/package.nix
+++ b/pkgs/by-name/wg/wg-access-server/package.nix
@@ -74,5 +74,16 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ xanderio ];
     mainProgram = "wg-access-server";
+    knownVulnerabilities = [
+      "GHSA-h44x-pmxc-7mc7"
+      "GHSA-57jm-pfvc-fjfm"
+      "GHSA-j62x-qc44-h6pj"
+      "GHSA-3r9j-j2hq-jqjq"
+      "GHSA-874h-2q53-hqq5"
+      "GHSA-2x34-vgm5-p43r"
+      "GHSA-jq7f-qgpg-h89m"
+      "GHSA-cp28-pjjc-j435"
+      "GHSA-5x2q-699x-3h63"
+    ];
   };
 })
