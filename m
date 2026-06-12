From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: fix sources order
Date: Fri, 12 Jun 2026 08:30:21 +0000
Message-ID: <530984.patch.ae0f00e844e4@nixpkgs.nixlore.dev>
In-Reply-To: <530984@nixpkgs.nixlore.dev>
References: <530984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530984/commits/ae0f00e844e4a57156e8814c0347ea2d61e9b2db
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gear needs to go later, so gear/kmime wins over frameworks/kmime
---
 pkgs/kde/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index 70b140ecf133..58cdeab2dfc8 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -20,8 +20,8 @@ let
       plasma = import ./plasma { inherit (self) callPackage; };
 
       sets = [
-        "gear"
         "frameworks"
+        "gear"
         "plasma"
       ];
 
