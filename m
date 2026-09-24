From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amp-cli: 0.0.1789315238-g490ac9 -> 0.0.1790208065-g64a2e5
Date: Thu, 24 Sep 2026 02:14:00 +0000
Message-ID: <566378.patch.0db1a2e64b64@nixpkgs.nixlore.dev>
In-Reply-To: <566378@nixpkgs.nixlore.dev>
References: <566378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566378/commits/0db1a2e64b640d26e5e5d291a4ab8b06fd6fa900
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amp-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/am/amp-cli/package.nix b/pkgs/by-name/am/amp-cli/package.nix
index 9713ac603aab..8a2d14fdcb06 100644
--- a/pkgs/by-name/am/amp-cli/package.nix
+++ b/pkgs/by-name/am/amp-cli/package.nix
@@ -26,7 +26,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "amp-cli";
-  version = "0.0.1789315238-g490ac9";
+  version = "0.0.1790208065-g64a2e5";
 
   src = finalAttrs.passthru.sources.${stdenvNoCC.hostPlatform.system};
 
@@ -77,9 +77,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         url = "https://static.ampcode.com/cli/${finalAttrs.version}/amp-${platform}.gz";
         hash =
           {
-            x86_64-linux = "sha256-8TmwN0PfWDM7zaFFY32fg3T+xZtaOyy/vs2ye9R7D3A=";
-            aarch64-linux = "sha256-lt4f/RgtanV90yNlsdO0LZ9ZRQJg2/0WC5/4iUeEwLk=";
-            aarch64-darwin = "sha256-m+e8Gb1IMBnZHZVyBzaEbUF/mFT+kbaOP/ydQHHdBhs=";
+            x86_64-linux = "sha256-acU6o9Q1xBu5+QdSV3Quo7fxlsnLBs89aoEE6AAtlU4=";
+            aarch64-linux = "sha256-eTBsxfAAia5hYvraS6XMpprB/CvBi0C6osGP0d7fW2w=";
+            aarch64-darwin = "sha256-DkxKI6fNTqPpz8zqX2/U10XvY0LeV9doeRf4QnuC0ag=";
           }
           .${system'};
       }
