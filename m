From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zulip: add debtquity as maintainer
Date: Fri, 13 Nov 2026 01:05:19 +0000
Message-ID: <587454.patch.5e41beb6221f@nixpkgs.nixlore.dev>
In-Reply-To: <587454@nixpkgs.nixlore.dev>
References: <587454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587454/commits/5e41beb6221f079ebe40706917bbd13ff7ae6f90
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* add self as maintainer to ensure darwin platform works
---
 pkgs/by-name/zu/zulip/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/zu/zulip/package.nix b/pkgs/by-name/zu/zulip/package.nix
index 3356d3cc2297..7260baebdb7a 100644
--- a/pkgs/by-name/zu/zulip/package.nix
+++ b/pkgs/by-name/zu/zulip/package.nix
@@ -128,7 +128,10 @@ stdenv.mkDerivation (finalAttrs: {
     downloadPage = "https://github.com/zulip/zulip-desktop";
     changelog = "https://github.com/zulip/zulip-desktop/blob/v${finalAttrs.version}/changelog.md";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ andersk ];
+    maintainers = with lib.maintainers; [
+      andersk
+      debtquity
+    ];
     platforms = lib.platforms.unix;
     mainProgram = "zulip";
   };
