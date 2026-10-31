From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/portmaster: add azahi to maintainers
Date: Sat, 31 Oct 2026 19:33:27 +0000
Message-ID: <581504.patch.7b7691cf0652@nixpkgs.nixlore.dev>
In-Reply-To: <581504@nixpkgs.nixlore.dev>
References: <581504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581504/commits/7b7691cf0652d240e4bbd98cf958c131d3753734
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/portmaster.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/portmaster.nix b/nixos/tests/portmaster.nix
index f0a0182844ac..cff3ad131643 100644
--- a/nixos/tests/portmaster.nix
+++ b/nixos/tests/portmaster.nix
@@ -82,6 +82,7 @@ in
   name = "portmaster";
   meta.maintainers = with lib.maintainers; [
     WitteShadovv
+    azahi
     nyabinary
   ];
 
