From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ivpn{,-service}: add blenderfreaky as maintainer
Date: Thu, 21 Aug 2025 03:25:36 +0000
Message-ID: <435468.patch.3ef74d5fd2f1@nixpkgs.nixlore.dev>
In-Reply-To: <435468@nixpkgs.nixlore.dev>
References: <435468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435468/commits/3ef74d5fd2f15e2c296374679ef91199ab55290e
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ivpn/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/ivpn/default.nix b/pkgs/tools/networking/ivpn/default.nix
index e87b9ba4c693..39299da1a681 100644
--- a/pkgs/tools/networking/ivpn/default.nix
+++ b/pkgs/tools/networking/ivpn/default.nix
@@ -55,7 +55,10 @@ builtins.mapAttrs
           homepage = "https://www.ivpn.net/apps";
           changelog = "https://github.com/ivpn/desktop-app/releases/tag/v${version}";
           license = lib.licenses.gpl3Only;
-          maintainers = with lib.maintainers; [ urandom ];
+          maintainers = with lib.maintainers; [
+            urandom
+            blenderfreaky
+          ];
           mainProgram = "ivpn";
         };
       }
