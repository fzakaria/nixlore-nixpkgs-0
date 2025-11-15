From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/scx: add scx_beerland
Date: Sat, 15 Nov 2025 18:21:37 +0000
Message-ID: <461999.patch.6179fbb1c73a@nixpkgs.nixlore.dev>
In-Reply-To: <461999@nixpkgs.nixlore.dev>
References: <461999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461999/commits/6179fbb1c73af33cb88b687d67327302bbcbbdee
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/scheduling/scx.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/scheduling/scx.nix b/nixos/modules/services/scheduling/scx.nix
index dc2e5178dc58..612c4995879a 100644
--- a/nixos/modules/services/scheduling/scx.nix
+++ b/nixos/modules/services/scheduling/scx.nix
@@ -38,6 +38,7 @@ in
 
     scheduler = lib.mkOption {
       type = lib.types.enum [
+        "scx_beerland"
         "scx_bpfland"
         "scx_chaos"
         "scx_cosmos"
