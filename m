From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.telegraf: switch to containers
Date: Sun, 17 May 2026 22:48:11 +0000
Message-ID: <521391.patch.cacec5f0c979@nixpkgs.nixlore.dev>
In-Reply-To: <521391@nixpkgs.nixlore.dev>
References: <521391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521391/commits/cacec5f0c979f5a21dddb026a3508923d6155231
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/telegraf.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/telegraf.nix b/nixos/tests/telegraf.nix
index e09b1848882f..68abd2f5f158 100644
--- a/nixos/tests/telegraf.nix
+++ b/nixos/tests/telegraf.nix
@@ -5,7 +5,7 @@
     maintainers = [ mic92 ];
   };
 
-  nodes.machine =
+  containers.machine =
     { ... }:
     {
       services.telegraf.enable = true;
