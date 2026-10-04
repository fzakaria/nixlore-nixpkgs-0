From: "nemonical" <admin@nemonical.art>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add `isSystemUser = true`
Date: Sun, 04 Oct 2026 10:38:32 +0000
Message-ID: <570122.patch.594ed52471ff@nixpkgs.nixlore.dev>
In-Reply-To: <570122@nixpkgs.nixlore.dev>
References: <570122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570122/commits/594ed52471ff0bded094e1ed9a410420056ec3c6
X-GitHub-Login: nemonical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/hyphanet.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/hyphanet.nix b/nixos/modules/services/networking/hyphanet.nix
index 5ba93439c1a1..1343ff07d0aa 100644
--- a/nixos/modules/services/networking/hyphanet.nix
+++ b/nixos/modules/services/networking/hyphanet.nix
@@ -43,6 +43,7 @@ in
     };
 
     users.users.${userName} = {
+      isSystemUser = true;
       group = userName;
       description = "Hyphanet daemon user";
       home = varDir;
