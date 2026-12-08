From: "Vinso" <8vinso8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/throne: allow resolve1.set-dns-over-tls action
Date: Tue, 08 Dec 2026 01:00:25 +0000
Message-ID: <599039.patch.9153dcc2fbd5@nixpkgs.nixlore.dev>
In-Reply-To: <599039@nixpkgs.nixlore.dev>
References: <599039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599039/commits/9153dcc2fbd5f4e5735c6a45dd0b96ece111b98d
X-GitHub-Login: 8Vinso8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/throne.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/throne.nix b/nixos/modules/programs/throne.nix
index 633d09f13cdc..b4d0682cfcd4 100644
--- a/nixos/modules/programs/throne.nix
+++ b/nixos/modules/programs/throne.nix
@@ -75,6 +75,7 @@ in
                 "org.freedesktop.resolve1.flush-caches",
                 "org.freedesktop.resolve1.revert",
                 "org.freedesktop.resolve1.set-default-route",
+                "org.freedesktop.resolve1.set-dns-over-tls",
                 "org.freedesktop.resolve1.set-dns-servers",
                 "org.freedesktop.resolve1.set-domains"
               ];
