From: "blaobla" <35721724+blaobla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Apply suggestion from @felbinger
Date: Tue, 19 May 2026 09:07:21 +0000
Message-ID: <521877.patch.80eb18bf45fb@nixpkgs.nixlore.dev>
In-Reply-To: <521877@nixpkgs.nixlore.dev>
References: <521877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521877/commits/80eb18bf45fbeecb1a9b475665af1755099cedb0
X-GitHub-Login: blaobla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nico Felbinger <26925347+felbinger@users.noreply.github.com>
---
 nixos/modules/services/networking/hysteria.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/hysteria.nix b/nixos/modules/services/networking/hysteria.nix
index 08ae6874b70a..0a9ba7102fc9 100644
--- a/nixos/modules/services/networking/hysteria.nix
+++ b/nixos/modules/services/networking/hysteria.nix
@@ -10,9 +10,7 @@ let
   cfg = config.services.hysteria;
 in
 {
-  meta = with lib.maintainers; {
-    maintainers = [ blaobla ];
-  };
+  meta.maintainers = with lib.maintainers; [ blaobla ];
 
   options = {
     services.hysteria = with lib; {
