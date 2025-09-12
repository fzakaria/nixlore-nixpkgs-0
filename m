From: "6e696e6f" <dev@6e696e6f.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/phpfpm: add description for poolOpt systemdServiceName
Date: Fri, 12 Sep 2025 11:10:27 +0000
Message-ID: <442340.patch.ca09222bfedb@nixpkgs.nixlore.dev>
In-Reply-To: <442340@nixpkgs.nixlore.dev>
References: <442340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442340/commits/ca09222bfedbe81eb97a1a61a778ae66a4d5b2ff
X-GitHub-Login: ninofaivre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/phpfpm/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
index 115a04124b88..3589cc22bbfe 100644
--- a/nixos/modules/services/web-servers/phpfpm/default.nix
+++ b/nixos/modules/services/web-servers/phpfpm/default.nix
@@ -159,6 +159,13 @@ let
           type = types.str;
           default = "phpfpm-${name}";
           example = "phpfpm-poolName";
+          description = ''
+            Name of the systemd service generated for this pool.
+
+            ::: {.note}
+            This option is read-only.
+            :::
+          '';
           readOnly = true;
         };
       };
