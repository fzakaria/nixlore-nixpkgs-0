From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/matrix-synapse: add nixos.org as trusted key server
Date: Sun, 22 Nov 2026 22:01:48 +0000
Message-ID: <591878.patch.855c20bde4f4@nixpkgs.nixlore.dev>
In-Reply-To: <591878@nixpkgs.nixlore.dev>
References: <591878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591878/commits/855c20bde4f495948f58550b6640da3cf7be3aee
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You already trust us for everything else in your Distro, so why not
this?

(cherry picked from commit 234bff16d4878ba89808a393fc91d3dc0e5cca94)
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
