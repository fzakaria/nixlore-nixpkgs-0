From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixosTests.dawarich: allocate more memory
Date: Tue, 01 Sep 2026 17:10:10 +0000
Message-ID: <558854.patch.5a1a5ef07060@nixpkgs.nixlore.dev>
In-Reply-To: <558854@nixpkgs.nixlore.dev>
References: <558854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558854/commits/5a1a5ef070607cbc9fcabf9e01b260397cdf13d4
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/web-apps/dawarich.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/web-apps/dawarich.nix b/nixos/tests/web-apps/dawarich.nix
index 37451a87913b..628fd9e06319 100644
--- a/nixos/tests/web-apps/dawarich.nix
+++ b/nixos/tests/web-apps/dawarich.nix
@@ -5,6 +5,8 @@
   nodes.machine =
     { lib, pkgs, ... }:
     {
+      virtualisation.memorySize = 1536;
+
       services.dawarich = {
         enable = true;
         localDomain = "localhost";
