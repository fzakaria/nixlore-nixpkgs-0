From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vkquake: 1.36.0 -> 1.37.0
Date: Mon, 12 Oct 2026 11:48:24 +0000
Message-ID: <573164.patch.2dbddee7e18c@nixpkgs.nixlore.dev>
In-Reply-To: <573164@nixpkgs.nixlore.dev>
References: <573164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573164/commits/2dbddee7e18cc5842375e38034b2bd802637892e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vk/vkquake/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vk/vkquake/package.nix b/pkgs/by-name/vk/vkquake/package.nix
index 32bd16a4de3c..0196ff05493d 100644
--- a/pkgs/by-name/vk/vkquake/package.nix
+++ b/pkgs/by-name/vk/vkquake/package.nix
@@ -24,13 +24,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "vkquake";
-  version = "1.36.0";
+  version = "1.37.0";
 
   src = fetchFromGitHub {
     owner = "Novum";
     repo = "vkQuake";
     tag = finalAttrs.version;
-    hash = "sha256-fdethtp6esp+44KBS9oeZ1To+B/WFVd/+bUUJGYPQ5E=";
+    hash = "sha256-tE8iQYbUe0FAQAXHgcBi+SWgyvHQM3pghQ2D7VkQNXE=";
   };
 
   nativeBuildInputs = [
