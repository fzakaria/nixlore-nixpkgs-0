From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/38] nixos/stub-ld: disable by default
Date: Wed, 06 May 2026 22:22:38 +0000
Message-ID: <517462.patch.323567217bdf@nixpkgs.nixlore.dev>
In-Reply-To: <517462@nixpkgs.nixlore.dev>
References: <517462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517462/commits/323567217bdfa2c8fba018ec0b587fb0525523ef
X-GitHub-Login: riz0id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/stub-ld.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/stub-ld.nix b/nixos/modules/config/stub-ld.nix
index 277ed7594566..44d594ddb3e9 100644
--- a/nixos/modules/config/stub-ld.nix
+++ b/nixos/modules/config/stub-ld.nix
@@ -49,7 +49,7 @@ in
     environment.stub-ld = {
       enable = mkOption {
         type = types.bool;
-        default = true;
+        default = false;
         example = false;
         description = ''
           Install a stub ELF loader to print an informative error message
