From: "Amaan Qureshi" <git@amaanq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasmtime: 48.0.1 -> 48.0.3
Date: Thu, 01 Oct 2026 04:45:51 +0000
Message-ID: <568885.patch.7067e510292b@nixpkgs.nixlore.dev>
In-Reply-To: <568885@nixpkgs.nixlore.dev>
References: <568885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568885/commits/7067e510292bfb29390eedc97651f887d77dbeb3
X-GitHub-Login: amaanq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmtime/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wasmtime/package.nix b/pkgs/by-name/wa/wasmtime/package.nix
index d94a10b84531..298cd5dfe22e 100644
--- a/pkgs/by-name/wa/wasmtime/package.nix
+++ b/pkgs/by-name/wa/wasmtime/package.nix
@@ -22,9 +22,9 @@ let
       cargoHash = "sha256-T7ci14LlPWYJ41moizwzsR4bH5AU1GdqRJRL8Iks3q8=";
     };
     main = {
-      version = "48.0.1";
-      hash = "sha256-nvDiKIyo0/BmwjPTfNGIX1kSVVJQbmjjT4qed0dr8cc=";
-      cargoHash = "sha256-NVea5PiuFTr1NrIcyEJSq0gFf2XkDZj/VKubHwO34U4=";
+      version = "48.0.3";
+      hash = "sha256-mS8/AohD5o9WvGErc1cseHZizLlVEqTqiHKO4/ulPaw=";
+      cargoHash = "sha256-PDaNI8PVmHGxFYjSC7wWfcU4hIfBSP/vjEpIrJBN3Ps=";
     };
   };
   source = sources.${variant};
