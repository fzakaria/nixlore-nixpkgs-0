From: "Vonfry" <dev@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/3proxy: add auto in services type
Date: Mon, 04 May 2026 06:14:50 +0000
Message-ID: <516345.patch.ddf7adbfe871@nixpkgs.nixlore.dev>
In-Reply-To: <516345@nixpkgs.nixlore.dev>
References: <516345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516345/commits/ddf7adbfe871771e8a37b781410cc6442cfbcabb
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/3proxy.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/3proxy.nix b/nixos/modules/services/networking/3proxy.nix
index dca17e8194ef..8531b41553bc 100644
--- a/nixos/modules/services/networking/3proxy.nix
+++ b/nixos/modules/services/networking/3proxy.nix
@@ -59,6 +59,7 @@ in
                 "dnspr"
                 "tcppm"
                 "udppm"
+                "auto"
               ];
               example = "proxy";
               description = ''
@@ -72,6 +73,7 @@ in
                 - `"dnspr"`: Caching DNS proxy (default port 53).
                 - `"tcppm"`: TCP portmapper.
                 - `"udppm"`: UDP portmapper.
+                - `"auto"`: Proxy with protocol autoselection between proxy / socks / tlspr.
               '';
             };
             bindAddress = lib.mkOption {
