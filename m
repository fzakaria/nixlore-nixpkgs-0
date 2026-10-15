From: "cubewhy" <qby140326@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: fix typo in allowAliases
Date: Thu, 15 Oct 2026 08:03:35 +0000
Message-ID: <574343.patch.e65d661bcaf5@nixpkgs.nixlore.dev>
In-Reply-To: <574343@nixpkgs.nixlore.dev>
References: <574343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574343/commits/e65d661bcaf5769814e1536ccdf8760340e6c0bf
X-GitHub-Login: cubewhy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index 6bec1e90a222..2b7d55a76741 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -101,7 +101,7 @@ let
       }
       // (lib.optionalAttrs config.allowAliases {
         kgamma = throw "kdePackages.kgamma was removed as it only worked in the X11 session, which is EOL upstream";
-        kwin-x11 = throw "kdePackages.kgamma was removed as it is EOL upstream";
+        kwin-x11 = throw "kdePackages.kwin-x11 was removed as it is EOL upstream";
         wacomtablet = throw "kdePackages.wacomtablet was removed as it only worked in the X11 session, which is EOL upstream";
       })
     );
