From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rabbitmq-server: 4.2.5 -> 4.2.9
Date: Sun, 06 Sep 2026 20:33:18 +0000
Message-ID: <560678.patch.ef1b2e6a3b18@nixpkgs.nixlore.dev>
In-Reply-To: <560678@nixpkgs.nixlore.dev>
References: <560678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560678/commits/ef1b2e6a3b18b9cc96936dc4325daa26bcb66402
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rabbitmq/rabbitmq-server/releases/tag/v4.2.9
https://github.com/rabbitmq/rabbitmq-server/releases/tag/v4.2.8
https://github.com/rabbitmq/rabbitmq-server/releases/tag/v4.2.7
https://github.com/rabbitmq/rabbitmq-server/releases/tag/v4.2.6

Fixes https://github.com/NixOS/nixpkgs/issues/542112
Fixes CVE-2026-57220, CVE-2026-57215, CVE-2026-57217, CVE-2026-57216,
CVE-2026-57221, CVE-2026-57219, CVE-2026-57218 and CVE-2026-57211.

Not-cherry-picked-because: unstable has been bumped to 4.3.x.
---
 pkgs/by-name/ra/rabbitmq-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rabbitmq-server/package.nix b/pkgs/by-name/ra/rabbitmq-server/package.nix
index 31fe4e99d498..c6828793ea6b 100644
--- a/pkgs/by-name/ra/rabbitmq-server/package.nix
+++ b/pkgs/by-name/ra/rabbitmq-server/package.nix
@@ -46,12 +46,12 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rabbitmq-server";
-  version = "4.2.5";
+  version = "4.2.9";
 
   # when updating, consider bumping elixir version in all-packages.nix
   src = fetchurl {
     url = "https://github.com/rabbitmq/rabbitmq-server/releases/download/v${finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}.tar.xz";
-    hash = "sha256-cI/imLX4pdZTl1HDKaE2WwOOaWpwC78KyqWHmxsFQj0=";
+    hash = "sha256-3enC+vDQcQh9WMKPpefxjwcYBTxLehJvlBfmixnFEIQ=";
   };
 
   nativeBuildInputs = [
