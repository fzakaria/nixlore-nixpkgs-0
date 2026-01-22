From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squid: remove cobalt as maintainer for test
Date: Thu, 22 Jan 2026 22:54:11 +0000
Message-ID: <482835.patch.05917d7d3e11@nixpkgs.nixlore.dev>
In-Reply-To: <482835@nixpkgs.nixlore.dev>
References: <482835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482835/commits/05917d7d3e11e0063dc1b6f6eaaa6a9562acca9c
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/squid.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/squid.nix b/nixos/tests/squid.nix
index 77552b237f34..188c3840178c 100644
--- a/nixos/tests/squid.nix
+++ b/nixos/tests/squid.nix
@@ -43,7 +43,6 @@ let
 in
 {
   name = "squid";
-  meta.maintainers = with lib.maintainers; [ cobalt ];
 
   node.pkgsReadOnly = false;
 
