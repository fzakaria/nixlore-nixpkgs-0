From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nextdns: add stepbrobd to maintainers
Date: Sat, 31 Oct 2026 12:00:58 +0000
Message-ID: <581384.patch.2c0e05505c46@nixpkgs.nixlore.dev>
In-Reply-To: <581384@nixpkgs.nixlore.dev>
References: <581384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581384/commits/2c0e05505c46b152aa8a13477cfd5ac2d48ac15e
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextdns/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/nextdns/package.nix b/pkgs/by-name/ne/nextdns/package.nix
index e7ca221fd256..f959b118665f 100644
--- a/pkgs/by-name/ne/nextdns/package.nix
+++ b/pkgs/by-name/ne/nextdns/package.nix
@@ -35,7 +35,10 @@ buildGoModule (finalAttrs: {
     description = "NextDNS DNS/53 to DoH Proxy";
     homepage = "https://nextdns.io";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pnelson ];
+    maintainers = with lib.maintainers; [
+      pnelson
+      stepbrobd
+    ];
     mainProgram = "nextdns";
   };
 })
