From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/scx: add missing schedulers
Date: Tue, 26 Aug 2025 16:05:55 +0000
Message-ID: <437169.patch.5003548aaa84@nixpkgs.nixlore.dev>
In-Reply-To: <437169@nixpkgs.nixlore.dev>
References: <437169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437169/commits/5003548aaa845238d34e780ee3e606164d544606
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/scheduling/scx.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/scheduling/scx.nix b/nixos/modules/services/scheduling/scx.nix
index 7f92587f75e1..c43aeb304341 100644
--- a/nixos/modules/services/scheduling/scx.nix
+++ b/nixos/modules/services/scheduling/scx.nix
@@ -39,6 +39,8 @@ in
     scheduler = lib.mkOption {
       type = lib.types.enum [
         "scx_bpfland"
+        "scx_chaos"
+        "scx_cosmos"
         "scx_central"
         "scx_flash"
         "scx_flatcg"
@@ -46,14 +48,18 @@ in
         "scx_layered"
         "scx_mitosis"
         "scx_nest"
+        "scx_p2dq"
         "scx_pair"
+        "scx_prev"
         "scx_qmap"
         "scx_rlfifo"
         "scx_rustland"
         "scx_rusty"
         "scx_sdt"
         "scx_simple"
+        "scx_tickless"
         "scx_userland"
+        "scx_wd40"
       ];
       default = "scx_rustland";
       example = "scx_bpfland";
