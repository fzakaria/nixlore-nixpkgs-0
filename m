From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netbird: approve more used actions
Date: Wed, 18 Nov 2026 00:48:20 +0000
Message-ID: <589706.patch.edf5fce42a2c@nixpkgs.nixlore.dev>
In-Reply-To: <589706@nixpkgs.nixlore.dev>
References: <589706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589706/commits/edf5fce42a2cf4f371543eabf4848fec19315ebf
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/netbird.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
index 1142a216ed4f..1194964b1ebd 100644
--- a/nixos/modules/services/networking/netbird.nix
+++ b/nixos/modules/services/networking/netbird.nix
@@ -729,6 +729,8 @@ in
             "org.freedesktop.resolve1.set-dns-servers",
             "org.freedesktop.resolve1.set-domains",
             "org.freedesktop.resolve1.set-dnssec",
+            "org.freedesktop.resolve1.set-dns-over-tls",
+            "org.freedesktop.resolve1.flush-caches",
           ];
           var users = ${builtins.toJSON (toHardenedClientList (client: client.user.name))};
 
