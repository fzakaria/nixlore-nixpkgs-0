From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/55] nixos/stub-ld: disable by default
Date: Tue, 22 Jul 2025 00:26:29 +0000
Message-ID: <427277.patch.27cd1f448061@nixpkgs.nixlore.dev>
In-Reply-To: <427277@nixpkgs.nixlore.dev>
References: <427277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427277/commits/27cd1f44806114846058766f035565a7371515c5
X-GitHub-Login: canberkkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/stub-ld.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/stub-ld.nix b/nixos/modules/config/stub-ld.nix
index 836cd129e22f..7c281bafce50 100644
--- a/nixos/modules/config/stub-ld.nix
+++ b/nixos/modules/config/stub-ld.nix
@@ -52,7 +52,7 @@ in
     environment.stub-ld = {
       enable = mkOption {
         type = types.bool;
-        default = true;
+        default = false;
         example = false;
         description = ''
           Install a stub ELF loader to print an informative error message
