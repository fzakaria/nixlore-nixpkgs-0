From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/90] nixos/umurmur: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:00 +0000
Message-ID: <450933.patch.6af6e41f34b3@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/6af6e41f34b3c55a5ba9b99cfdddeb1a0f44e225
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/umurmur.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/umurmur.nix b/nixos/modules/services/networking/umurmur.nix
index 8a821534c585..bfef1f64fabd 100644
--- a/nixos/modules/services/networking/umurmur.nix
+++ b/nixos/modules/services/networking/umurmur.nix
@@ -113,19 +113,19 @@ in
             };
 
             certificate = lib.mkOption {
-              type = lib.types.str;
+              type = lib.types.path;
               default = "/var/lib/private/umurmur/cert.crt";
               description = "Path to your SSL certificate. Generates self-signed automatically if not exists.";
             };
 
             private_key = lib.mkOption {
-              type = lib.types.str;
+              type = lib.types.path;
               default = "/var/lib/private/umurmur/key.key";
               description = "Path to your SSL key. Generates self-signed automatically if not exists.";
             };
 
             ca_path = lib.mkOption {
-              type = lib.types.nullOr lib.types.str;
+              type = lib.types.nullOr lib.types.path;
               default = null;
               description = "Path to your SSL CA certificate.";
             };
