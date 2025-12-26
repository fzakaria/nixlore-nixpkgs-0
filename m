From: "zack kourouma" <zack@kourouma.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ivpn-service: Add ip route 2 to makeBinPath
Date: Fri, 26 Dec 2025 16:26:18 +0000
Message-ID: <474377.patch.acda25e345ca@nixpkgs.nixlore.dev>
In-Reply-To: <474377@nixpkgs.nixlore.dev>
References: <474377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474377/commits/acda25e345ca995eaa7ae8a8d6062652837f9863
X-GitHub-Login: zkourouma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iv/ivpn-service/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/iv/ivpn-service/package.nix b/pkgs/by-name/iv/ivpn-service/package.nix
index 81d3793454d9..41ded0f05e00 100644
--- a/pkgs/by-name/iv/ivpn-service/package.nix
+++ b/pkgs/by-name/iv/ivpn-service/package.nix
@@ -85,6 +85,7 @@ buildGoModule (finalAttrs: {
           iptables
           gawk
           util-linux
+          iproute2
         ]
       }
   '';
