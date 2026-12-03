From: "nemonical" <admin@nemonical.art>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hyphanet: fix #570114
Date: Thu, 03 Dec 2026 23:10:13 +0000
Message-ID: <597251.patch.419f89c222f9@nixpkgs.nixlore.dev>
In-Reply-To: <597251@nixpkgs.nixlore.dev>
References: <597251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597251/commits/419f89c222f9f2163ae68501e2b91986bf9ead9a
X-GitHub-Login: nemonical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/hyphanet.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/hyphanet.nix b/nixos/modules/services/networking/hyphanet.nix
index 5ba93439c1a1..90441d8abe00 100644
--- a/nixos/modules/services/networking/hyphanet.nix
+++ b/nixos/modules/services/networking/hyphanet.nix
@@ -47,6 +47,7 @@ in
       description = "Hyphanet daemon user";
       home = varDir;
       createHome = true;
+      isSystemUser = true;
     };
 
     users.groups.${userName} = { };
