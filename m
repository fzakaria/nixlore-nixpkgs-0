From: "Dimakow" <dimakow@nextstack.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Change 'scope' to 'path' in webdav configuration after v5 release
Date: Tue, 28 Oct 2025 19:24:41 +0000
Message-ID: <456543.patch.5165453cafb9@nixpkgs.nixlore.dev>
In-Reply-To: <456543@nixpkgs.nixlore.dev>
References: <456543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456543/commits/5165453cafb9c1a5c5664def48ec98706018065a
X-GitHub-Login: dimakow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/hacdias/webdav/issues/162
---
 nixos/modules/services/network-filesystems/webdav.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/webdav.nix b/nixos/modules/services/network-filesystems/webdav.nix
index 656f9c779e90..19bb7830470a 100644
--- a/nixos/modules/services/network-filesystems/webdav.nix
+++ b/nixos/modules/services/network-filesystems/webdav.nix
@@ -45,7 +45,7 @@ in
           {
               address = "0.0.0.0";
               port = 8080;
-              scope = "/srv/public";
+              path = "/srv/public";
               modify = true;
               auth = true;
               users = [
