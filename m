From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netbird: correct document
Date: Mon, 13 Oct 2025 00:42:59 +0000
Message-ID: <451513.patch.b47d31568d21@nixpkgs.nixlore.dev>
In-Reply-To: <451513@nixpkgs.nixlore.dev>
References: <451513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451513/commits/b47d31568d21cd5c9cfa9623aa861aad6a29120b
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/netbird.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
index 7b9b7183394c..a39e81a5a5ec 100644
--- a/nixos/modules/services/networking/netbird.nix
+++ b/nixos/modules/services/networking/netbird.nix
@@ -92,7 +92,6 @@ in
         services.netbird.clients.default = {
           port = 51820;
           name = "netbird";
-          systemd.name = "netbird";
           interface = "wt0";
           hardened = false;
         };
