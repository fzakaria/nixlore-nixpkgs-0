From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/90] nixos/conduit: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:26 +0000
Message-ID: <450933.patch.36c7c1b67ab8@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/36c7c1b67ab8f150e1cb4cfb8b1bc50423b26339
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/conduit.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/matrix/conduit.nix b/nixos/modules/services/matrix/conduit.nix
index 3d33980f6c9e..492fa943e0e2 100644
--- a/nixos/modules/services/matrix/conduit.nix
+++ b/nixos/modules/services/matrix/conduit.nix
@@ -92,7 +92,7 @@ in
             description = "Address to listen on for connections by the reverse proxy/tls terminator.";
           };
           global.database_path = lib.mkOption {
-            type = lib.types.str;
+            type = lib.types.path;
             default = "/var/lib/matrix-conduit/";
             readOnly = true;
             description = ''
