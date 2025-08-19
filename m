From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/portable/service: Drop unused parameters
Date: Tue, 19 Aug 2025 18:16:06 +0000
Message-ID: <435060.patch.5ff768593e26@nixpkgs.nixlore.dev>
In-Reply-To: <435060@nixpkgs.nixlore.dev>
References: <435060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435060/commits/5ff768593e26e3b3513599d9a72b839a8b070c16
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/service/portable/service.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/system/service/portable/service.nix b/nixos/modules/system/service/portable/service.nix
index b62b23e09a67..5d2897bf44b6 100644
--- a/nixos/modules/system/service/portable/service.nix
+++ b/nixos/modules/system/service/portable/service.nix
@@ -1,7 +1,5 @@
 {
   lib,
-  config,
-  options,
   ...
 }:
 let
