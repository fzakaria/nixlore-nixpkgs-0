From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/matrix-synapse: add nixos.org as trusted key server
Date: Fri, 20 Nov 2026 23:25:38 +0000
Message-ID: <591067.patch.234bff16d487@nixpkgs.nixlore.dev>
In-Reply-To: <591067@nixpkgs.nixlore.dev>
References: <591067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591067/commits/234bff16d4878ba89808a393fc91d3dc0e5cca94
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You already trust us for everything else in your Distro, so why not
this?
---
 nixos/modules/services/matrix/synapse.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
index 1dc024ca1be2..6ffdfb11b2bb 100644
--- a/nixos/modules/services/matrix/synapse.nix
+++ b/nixos/modules/services/matrix/synapse.nix
@@ -1171,6 +1171,9 @@ in
                     {
                       server_name = "matrix.org";
                     }
+                    {
+                      server_name = "nixos.org";
+                    }
                   ];
                   description = ''
                     The trusted servers to download signing keys from.
