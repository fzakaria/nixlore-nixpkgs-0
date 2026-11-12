From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/webhook: adopt services.webhook
Date: Thu, 12 Nov 2026 19:57:05 +0000
Message-ID: <587339.patch.98712e908d25@nixpkgs.nixlore.dev>
In-Reply-To: <587339@nixpkgs.nixlore.dev>
References: <587339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587339/commits/98712e908d25603cd16ed95f2958c7349872108a
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/webhook.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
index 12de959b9f2d..c2d40e29c66d 100644
--- a/nixos/modules/services/networking/webhook.nix
+++ b/nixos/modules/services/networking/webhook.nix
@@ -41,6 +41,10 @@ let
 
 in
 {
+  meta.maintainers = [
+    lib.maintainers.quantenzitrone
+  ];
+
   options = {
     services.webhook = {
       enable = mkEnableOption ''
