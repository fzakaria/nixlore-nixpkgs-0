From: "Felix Zieger" <67903933+felixzieger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/bulwark: provide writable cache directory
Date: Fri, 16 Oct 2026 15:13:42 +0000
Message-ID: <574870.patch.7324b55c71a4@nixpkgs.nixlore.dev>
In-Reply-To: <574870@nixpkgs.nixlore.dev>
References: <574870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574870/commits/7324b55c71a46fc9512f1c85951ac7e2ff5f7720
X-GitHub-Login: felixzieger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/bulwark.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
index 916c96a4a832..11862bfa742d 100644
--- a/nixos/modules/services/web-apps/bulwark.nix
+++ b/nixos/modules/services/web-apps/bulwark.nix
@@ -656,6 +656,7 @@ in
 
         AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
         StateDirectory = "bulwark";
+        CacheDirectory = "bulwark";
         BindReadOnlyPaths = [
           "/nix/store"
         ];
