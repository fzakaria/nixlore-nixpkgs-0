From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/flood: add `AF_NETLINK` to `RestrictedAddressFamilies`
Date: Tue, 14 Apr 2026 09:02:57 +0000
Message-ID: <509865.patch.e76ee720676d@nixpkgs.nixlore.dev>
In-Reply-To: <509865@nixpkgs.nixlore.dev>
References: <509865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509865/commits/e76ee720676d42d427c12f6a52ed9db38124b755
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/torrent/flood.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/torrent/flood.nix b/nixos/modules/services/torrent/flood.nix
index 658ce55939f6..ed99e3a16cf8 100644
--- a/nixos/modules/services/torrent/flood.nix
+++ b/nixos/modules/services/torrent/flood.nix
@@ -80,6 +80,7 @@ in
           "AF_UNIX"
           "AF_INET"
           "AF_INET6"
+          "AF_NETLINK"
         ];
         RestrictNamespaces = true;
         RestrictRealtime = true;
